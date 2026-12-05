// AgentStatus.qml — coding agents (Claude Code) per project space
//
// The agent-status hook (~/.config/agent-status/agent-status, wired in
// ~/.claude/settings.json) writes one file per session to
// $XDG_RUNTIME_DIR/agent-status. This reads them every second, maps each
// session to a space by its folder, and notifies when an agent needs you or
// finishes somewhere else. Clicking the notification goes to that space.
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Scope {
    id: root

    // [{ agent, session, cwd, state, message, time, space }]
    property var sessions: []
    // session id -> state already notified / seen, to only react to transitions
    property var lastState: ({})
    property var seenDone: ({})

    readonly property var rank: ({ waiting: 4, error: 3, working: 2, done: 1 })
    readonly property int staleAfter: 12 * 3600     // seconds; crashed sessions never send SessionEnd

    // Most urgent state of a space: waiting > error > working > done (unseen) > ""
    function stateOf(k) {
        let best = "";
        for (const s of sessions) {
            if (s.space !== k) continue;
            if (s.state === "done" && seenDone[s.session]) continue;
            if (!best || rank[s.state] > rank[best]) best = s.state;
        }
        return best;
    }
    function countOf(k) { return sessions.filter(s => s.space === k).length; }

    // Longest space folder that contains cwd; home (0) otherwise
    function spaceOfFolder(cwd) {
        let best = 0, len = 0;
        for (let k = 1; k <= Spaces.spaceCount; k++) {
            const f = Spaces.exists(k) ? Spaces.folderOf(k) : "";
            if (f && (cwd === f || cwd.startsWith(f + "/")) && f.length > len) { best = k; len = f.length; }
        }
        return best;
    }

    Process {
        id: reader
        command: ["sh", "-c", "cat \"${XDG_RUNTIME_DIR:-/tmp}\"/agent-status/*.json 2>/dev/null; true"]
        stdout: StdioCollector {
            onStreamFinished: {
                const now = Date.now() / 1000;
                const list = [];
                for (const line of text.split("\n")) {
                    if (!line.trim()) continue;
                    try {
                        const s = JSON.parse(line);
                        if (!s.session || !s.state || now - (s.time || 0) > root.staleAfter) continue;
                        s.space = root.spaceOfFolder(s.cwd || "");
                        list.push(s);
                    } catch (e) {}
                }
                root.sessions = list;
                root.react(list);
            }
        }
    }
    Timer { interval: 1000; running: true; repeat: true; triggeredOnStart: true; onTriggered: if (!reader.running) reader.running = true }

    // Looking at a space marks its finished agents as seen
    Connections {
        target: Spaces
        function onCurrentChanged() { root.markSeen(Spaces.current); }
    }
    function markSeen(k) {
        const s = Object.assign({}, seenDone);
        let changed = false;
        for (const x of sessions) if (x.space === k && x.state === "done" && !s[x.session]) { s[x.session] = true; changed = true; }
        if (changed) seenDone = s;
    }

    function react(list) {
        const prev = lastState, next = {};
        for (const s of list) {
            next[s.session] = s.state;
            if (prev[s.session] === s.state || prev[s.session] === undefined && s.state !== "waiting") continue;
            const name = Spaces.nameOf(s.space);
            const away = s.space !== Spaces.current;
            if (s.state === "waiting")
                notify(s.space, "critical", "Claude precisa de você · " + name, s.message || "Aguardando sua resposta");
            else if (s.state === "error")
                notify(s.space, "critical", "Claude parou com erro · " + name, s.cwd);
            else if (s.state === "done" && away)
                notify(s.space, "normal", "Claude terminou · " + name, s.cwd);
            if (s.state !== "done") {
                const d = Object.assign({}, seenDone); delete d[s.session]; seenDone = d;
            } else if (!away) {
                markSeen(s.space);
            }
        }
        lastState = next;
    }

    // ---- Super+. : go to the next agent that wants you (waiting, then error,
    // then finished-and-unseen), oldest first, other spaces before this one;
    // then focus its terminal (Claude Code titles start with ✳ or a spinner)
    readonly property var attentionRank: ({ waiting: 3, error: 2, done: 1 })
    property int attentionSpace: -1
    function attention() {
        const list = sessions.filter(s => attentionRank[s.state] && !(s.state === "done" && seenDone[s.session]));
        if (!list.length) {
            Quickshell.execDetached(["notify-send", "-a", "Spaces", "-t", "1500", "Nenhum agente esperando por você"]);
            return;
        }
        list.sort((a, b) => (attentionRank[b.state] - attentionRank[a.state])
                         || ((a.space === Spaces.current) - (b.space === Spaces.current))
                         || (a.time - b.time));
        attentionSpace = list[0].space;
        Spaces.goSpace(attentionSpace);
        if (!agentWindow.running) agentWindow.running = true;
    }
    Process {
        id: agentWindow
        command: ["mmsg", "get", "all-clients"]
        stdout: StdioCollector {
            onStreamFinished: {
                let list = [];
                try { list = JSON.parse(text).clients || []; } catch (e) { return; }
                const k = root.attentionSpace;
                const w = list.find(c => c.tags && c.tags.length && Spaces.spaceOfTag(c.tags[0]) === k
                                         && /^[✳✻✽✶✢·◐◓◑◒⠀-⣿]/.test(c.title || ""));
                if (w) Spaces.jumpTo(w);
            }
        }
    }
    IpcHandler {
        target: "agents"
        function next(): void { root.attention(); }
        function list(): string { return JSON.stringify(root.sessions.map(s => [Spaces.nameOf(s.space), s.state, s.cwd])); }
    }

    // notify-send -A waits for the click and prints the action: then go to the space
    Component {
        id: notifier
        Process {
            id: np
            property int space: 0
            stdout: StdioCollector {
                onStreamFinished: if (text.trim() === "default") Spaces.goSpace(np.space)
            }
            onExited: destroy()
        }
    }
    function notify(space, urgency, title, body) {
        const p = notifier.createObject(root, { space: space });
        p.command = ["notify-send", "-a", "Agentes", "-u", urgency, "-i", "utilities-terminal",
                     "-A", "default=Ir para o space", title, body];
        p.running = true;
    }
}
