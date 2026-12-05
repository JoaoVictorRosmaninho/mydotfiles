// Spaces.qml — project spaces on top of mango tags (idea from t4t5/omarchy-spaces)
//
//   home     tags 1-9    the purpose map (browser, code, chat, terminals...)
//   space 1  tags 10-14  five tabs per project space
//   space 2  tags 15-19
//   space 3  tags 20-24
//   space 4  tags 25-29  (mango: tag_num=29)
//
// Everything in a space belongs to the same piece of work. Windows live on
// mango tags, so they survive a Quickshell restart; names, folders and the last
// tab of each space are saved in state/spaces.json.
//
// IPC (bound in mango/binds.conf):  qs ipc call spaces <fn> [arg]
//   tab N · moveTab N · tabNext · tabPrev · moveTabNext · moveTabPrev
//   space K (0 = home) · sendTo K · next · prev · pick · create · rename · close
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Scope {
    id: root

    readonly property int homeTabs: 9
    readonly property int tabsPerSpace: 5
    readonly property int spaceCount: 4

    // ---- persisted state: [{ name, folder } | null] for spaces 1..4, last tab per space
    property var spaces: [null, null, null, null]
    property var lastTab: [1, 1, 1, 1, 1]

    FileView {
        id: store
        path: Quickshell.env("HOME") + "/.config/quickshell/state/spaces.json"
        printErrors: false
        // Read once at startup: FileView fires loaded again after every setText,
        // which would overwrite newer in-memory state with what is on disk.
        onLoaded: {
            if (root.loaded) return;
            root.loaded = true;
            try {
                const d = JSON.parse(text());
                if (Array.isArray(d.spaces)) root.spaces = [0, 1, 2, 3].map(i => d.spaces[i] || null);
                if (Array.isArray(d.lastTab)) root.lastTab = [0, 1, 2, 3, 4].map(i => d.lastTab[i] || 1);
            } catch (e) { console.warn("spaces: bad state file: " + e); }
        }
        onLoadFailed: root.loaded = true
    }
    property bool loaded: false
    Timer { id: saveTimer; interval: 300; onTriggered: store.setText(JSON.stringify({ spaces: root.spaces, lastTab: root.lastTab }, null, 2)) }
    function save() { if (loaded) saveTimer.restart(); }

    // ---- where we are, derived from mango (single source of truth)
    readonly property int currentTag: {
        const m = Mango.focusedMonitor;
        return m && m.active_tags && m.active_tags.length ? m.active_tags[0] : 1;
    }
    readonly property int current: spaceOfTag(currentTag)       // 0 = home
    readonly property int currentTab: tabOfTag(currentTag)
    readonly property string currentName: nameOf(current)

    function spaceOfTag(t) { return t <= homeTabs ? 0 : Math.floor((t - homeTabs - 1) / tabsPerSpace) + 1; }
    function tabOfTag(t) { return t <= homeTabs ? t : (t - homeTabs - 1) % tabsPerSpace + 1; }
    function tabsOf(k) { return k === 0 ? homeTabs : tabsPerSpace; }
    function tagOf(k, tab) { return k === 0 ? tab : homeTabs + (k - 1) * tabsPerSpace + tab; }
    function exists(k) { return k === 0 || !!spaces[k - 1]; }
    function nameOf(k) { return k === 0 ? "home" : (spaces[k - 1] ? spaces[k - 1].name : "space " + k); }
    function folderOf(k) { return k === 0 ? Quickshell.env("HOME") : (spaces[k - 1] ? spaces[k - 1].folder : Quickshell.env("HOME")); }
    function existing() { return [0, 1, 2, 3, 4].filter(k => exists(k)); }

    // Remember the last tab of every space, to come back to it
    // (computed from currentTag itself: the derived current/currentTab bindings may
    // not be re-evaluated yet when this handler runs, and would give the old tab)
    onCurrentTagChanged: {
        const k = spaceOfTag(currentTag), tab = tabOfTag(currentTag);
        if (lastTab[k] !== tab) {
            const l = lastTab.slice(); l[k] = tab; lastTab = l; save();
        }
    }

    function windowsIn(k) {
        const m = Mango.focusedMonitor;
        if (!m || !m.tags) return 0;
        return m.tags.filter(t => spaceOfTag(t.index) === k).reduce((a, t) => a + t.client_count, 0);
    }

    // ---- tabs (inside the current space)
    function view(tag) { if (tag !== currentTag) Mango.dispatch("view," + tag + ",0"); }
    function goTab(n) {
        if (n < 1) return;
        if (n > tabsOf(current)) return;
        // Same key on the tab you are on: back to the previous tag (view_current_to_back)
        Mango.dispatch("view," + tagOf(current, n) + ",0");
    }
    function moveToTab(n) {
        if (n < 1 || n > tabsOf(current)) return;
        Mango.dispatch("tag," + tagOf(current, n) + ",0");
    }
    function stepTab(d) { return (currentTab - 1 + d + tabsOf(current)) % tabsOf(current) + 1; }

    // ---- spaces
    function goSpace(k) {
        if (k < 0 || k > spaceCount) return;
        if (!exists(k)) { create(k); return; }
        view(tagOf(k, lastTab[k] || 1));
    }
    // Take the focused window to space k (its last tab) and go with it
    function sendToSpace(k) {
        if (k < 0 || k > spaceCount || k === current) return;
        if (!exists(k)) { notify("Esse space ainda não existe", "Crie com Super+Ctrl+N ou Super+Ctrl+" + (k + 1) + "."); return; }
        Mango.dispatch("tag," + tagOf(k, lastTab[k] || 1) + ",0");
    }
    function step(d) {
        const list = existing();
        const i = list.indexOf(current);
        goSpace(list[(i + d + list.length) % list.length]);
    }
    function freeSlot() { for (let k = 1; k <= spaceCount; k++) if (!exists(k)) return k; return -1; }

    // New space: pick a project folder (zoxide + ~/projects), name it after the
    // folder, open a terminal there on its first tab.
    property int pendingSlot: -1
    function create(slot) {
        pendingSlot = slot !== undefined ? slot : freeSlot();
        if (pendingSlot < 0) {
            notify("Todos os 4 spaces estão em uso", "Feche um space vazio com Super+Ctrl+W.");
            return;
        }
        if (!folderPicker.running) folderPicker.running = true;
    }
    Process {
        id: folderPicker
        command: ["sh", "-c", `
            { zoxide query -l 2>/dev/null; find "$HOME/projects" "$HOME/Labs" -mindepth 1 -maxdepth 1 -type d 2>/dev/null; } \\
            | awk '!seen[$0]++' | sed "s|^$HOME|~|" \\
            | rofi -dmenu -i -p "novo space" -mesg "pasta do projeto" | sed "s|^~|$HOME|"`]
        stdout: StdioCollector {
            onStreamFinished: {
                const folder = text.trim();
                if (folder === "" || root.pendingSlot < 0) return;
                const k = root.pendingSlot;
                const s = root.spaces.slice();
                s[k - 1] = { name: folder.split("/").filter(x => x).pop() || folder, folder: folder };
                root.spaces = s;
                const l = root.lastTab.slice(); l[k] = 1; root.lastTab = l;
                root.save();
                Mango.dispatch("view," + root.tagOf(k, 1) + ",0");
                root.openLayout(k, true);
            }
        }
    }

    // ---- terminals and layout of a space
    readonly property string scripts: Quickshell.env("HOME") + "/.config/mango/scripts/"

    // Super+Shift+Enter: in a project space, a terminal of its tmux session
    // (closing it keeps what runs there); in home, a plain terminal
    function terminal() {
        if (current === 0) Quickshell.execDetached(["alacritty"]);
        else Quickshell.execDetached([scripts + "space-term", nameOf(current), folderOf(current)]);
    }

    // The project's .space.toml if it has one (space-template), else a terminal.
    // fallback=false (from the picker) only reports a missing template.
    function openLayout(k, fallback) {
        // $1 folder · $2 name · $3 tag of tab 1 · $4 space-template · $5 space-term
        Quickshell.execDetached(["sh", "-c", fallback
            ? "[ -f \"$1/.space.toml\" ] && exec \"$4\" \"$2\" \"$1\" \"$3\"; exec \"$5\" \"$2\" \"$1\""
            : "exec \"$4\" \"$2\" \"$1\" \"$3\"",
            "layout", folderOf(k), nameOf(k), String(tagOf(k, 1)),
            scripts + "space-template", scripts + "space-term"]);
    }

    // Picker by name (Super+Ctrl+Space): every space, plus create / rename / close
    Process {
        id: spacePicker
        stdout: StdioCollector {
            onStreamFinished: {
                const choice = text.trim();
                if (choice === "") return;
                if (choice.startsWith("+ ")) { root.create(); return; }
                if (choice.startsWith("✎ ")) { root.rename(); return; }
                if (choice.startsWith("▶ ")) { root.openLayout(root.current, false); return; }
                if (choice.startsWith("✕ ")) { root.close(); return; }
                const k = parseInt(choice);
                if (!isNaN(k)) root.goSpace(k === 1 ? 0 : k - 1);
            }
        }
    }
    function pick() {
        if (spacePicker.running) return;
        const lines = [];
        for (let k = 0; k <= spaceCount; k++) {
            if (!exists(k)) continue;
            const n = windowsIn(k);
            lines.push((k + 1) + "  " + nameOf(k) + (k === current ? "   ●" : "") + "   (" + n + (n === 1 ? " janela)" : " janelas)"));
        }
        if (freeSlot() > 0) lines.push("+ novo space");
        if (current > 0) lines.push("▶ abrir o molde de \"" + currentName + "\" (.space.toml)");
        if (current > 0) lines.push("✎ renomear \"" + currentName + "\"");
        if (current > 0) lines.push("✕ fechar \"" + currentName + "\" (só se vazio)");
        spacePicker.command = ["sh", "-c", "printf '%s\\n' \"$@\" | rofi -dmenu -i -p space -mesg 'Super+Ctrl+1..5 vai direto'", "pick"].concat(lines);
        spacePicker.running = true;
    }

    Process {
        id: renamer
        stdout: StdioCollector {
            onStreamFinished: {
                const name = text.trim();
                const k = root.current;
                if (k === 0 || !root.spaces[k - 1]) return;
                const s = root.spaces.slice();
                s[k - 1] = { name: name !== "" ? name : root.spaces[k - 1].folder.split("/").filter(x => x).pop(), folder: root.spaces[k - 1].folder };
                root.spaces = s;
                root.save();
            }
        }
    }
    function rename() {
        if (current === 0 || renamer.running) return;
        renamer.command = ["sh", "-c", "printf '' | rofi -dmenu -p 'nome do space' -filter \"$1\"", "rename", currentName];
        renamer.running = true;
    }

    // Closing only frees an empty space (never closes windows)
    function close() {
        const k = current;
        if (k === 0) return;
        const n = windowsIn(k);
        if (n > 0) {
            notify("Space \"" + nameOf(k) + "\" ainda tem " + n + (n === 1 ? " janela" : " janelas"), "Feche ou mova as janelas antes de fechar o space.");
            return;
        }
        const s = spaces.slice(); s[k - 1] = null; spaces = s; save();
        goSpace(0);
    }

    // ---- window finder (Super+/): every window of every space, by name
    property var finderClients: []
    Process {
        id: clientsReader
        command: ["mmsg", "get", "all-clients"]
        stdout: StdioCollector {
            onStreamFinished: {
                let list = [];
                try { list = JSON.parse(text).clients || []; } catch (e) { return; }
                // current space first, then by space and tab
                list.sort((a, b) => root.sortKey(a) - root.sortKey(b));
                root.finderClients = list;
                const lines = list.map(c => root.describe(c));
                finderPicker.command = ["sh", "-c", "printf '%s\\n' \"$@\" | rofi -dmenu -i -format i -p janela -mesg 'qualquer pedaço do nome, app ou space'", "find"].concat(lines);
                finderPicker.running = true;
            }
        }
    }
    function sortKey(c) {
        const t = c.tags && c.tags.length ? c.tags[0] : 0;
        if (!t) return 9999;                              // scratchpads last
        const k = spaceOfTag(t);
        return (k === current ? 0 : (k + 1) * 100) + t;
    }
    function describe(c) {
        const t = c.tags && c.tags.length ? c.tags[0] : 0;
        const where = t ? nameOf(spaceOfTag(t)) + " › " + tabOfTag(t) : "scratchpad";
        const title = (c.title || "").length > 70 ? c.title.substring(0, 69) + "…" : (c.title || "");
        return where + "    " + (c.appid || "?") + " — " + title;
    }
    Process {
        id: finderPicker
        stdout: StdioCollector {
            onStreamFinished: {
                const i = parseInt(text.trim());
                if (isNaN(i) || i < 0 || i >= root.finderClients.length) return;
                root.jumpTo(root.finderClients[i]);
            }
        }
    }
    function findWindow() { if (!clientsReader.running && !finderPicker.running) clientsReader.running = true; }

    // Show and focus a client: switch to its tab, or show it if it is a hidden scratchpad
    function jumpTo(c) {
        const t = c.tags && c.tags.length ? c.tags[0] : 0;
        if (c.is_namedscratchpad && !c.is_visible) Mango.dispatch("toggle_named_scratchpad," + c.appid + ",none");
        else if (t) view(t);
        Mango.dispatch("focusid," + c.id);
    }

    // ---- git per space: { k: { branch, dirty } }, refreshed every 5 s
    property var git: ({})
    function gitOf(k) { return git[k] || null; }
    Process {
        id: gitReader
        stdout: StdioCollector {
            onStreamFinished: {
                const g = {};
                for (const line of text.split("\n")) {
                    const p = line.split("\t");
                    if (p.length === 3 && p[1]) g[parseInt(p[0])] = { branch: p[1], dirty: parseInt(p[2]) || 0 };
                }
                root.git = g;
            }
        }
    }
    Timer {
        interval: 5000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            if (gitReader.running) return;
            const args = [];
            for (let k = 1; k <= root.spaceCount; k++) if (root.exists(k)) args.push(String(k), root.folderOf(k));
            if (args.length === 0) { root.git = {}; return; }
            gitReader.command = ["sh", "-c", `
                while [ $# -gt 1 ]; do
                    k=$1; d=$2; shift 2
                    b=$(git -C "$d" symbolic-ref --short -q HEAD 2>/dev/null || git -C "$d" rev-parse --short HEAD 2>/dev/null) || continue
                    n=$(git -C "$d" status --porcelain 2>/dev/null | wc -l)
                    printf '%s\t%s\t%s\n' "$k" "$b" "$n"
                done`, "git"].concat(args);
            gitReader.running = true;
        }
    }

    function notify(title, body) { Quickshell.execDetached(["notify-send", "-a", "Spaces", title, body]); }

    IpcHandler {
        target: "spaces"
        function tab(n: int): void { root.goTab(n); }
        function moveTab(n: int): void { root.moveToTab(n); }
        function tabNext(): void { root.goTab(root.stepTab(1)); }
        function tabPrev(): void { root.goTab(root.stepTab(-1)); }
        function moveTabNext(): void { root.moveToTab(root.stepTab(1)); }
        function moveTabPrev(): void { root.moveToTab(root.stepTab(-1)); }
        function space(k: int): void { root.goSpace(k); }
        function sendTo(k: int): void { root.sendToSpace(k); }
        function next(): void { root.step(1); }
        function prev(): void { root.step(-1); }
        function pick(): void { root.pick(); }
        function find(): void { root.findWindow(); }
        function terminal(): void { root.terminal(); }
        function layout(): void { if (root.current > 0) root.openLayout(root.current, false); }
        function create(): void { root.create(); }
        function rename(): void { root.rename(); }
        function close(): void { root.close(); }
        function current(): string { return root.current + " " + root.currentName + " tab " + root.currentTab; }
    }
}
