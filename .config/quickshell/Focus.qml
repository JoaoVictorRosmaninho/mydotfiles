// Focus.qml — focus mode: only coding agents ("Agentes") and critical
// notifications pop up; everything else goes quietly to the history.
// Turning it off tells how many were held and from which apps.
// Toggle: Super+Alt+F, right-click on the bell, `qs ipc call focus toggle`.
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Scope {
    id: root

    property bool on: false
    property real since: 0
    property int held: 0
    property var heldApps: ({})        // app name -> count

    // Called by Notifications.qml for every new notification: false = keep quiet
    function allows(appName, critical) {
        if (!on || critical || appName === "Agentes" || appName === "Foco") return true;
        held++;
        const a = Object.assign({}, heldApps);
        a[appName || "?"] = (a[appName || "?"] || 0) + 1;
        heldApps = a;
        return false;
    }

    function toggle() {
        if (!on) {
            held = 0; heldApps = {}; since = Date.now(); on = true;
            Quickshell.execDetached(["notify-send", "-a", "Foco", "-t", "2500", "Modo foco ligado",
                                     "Só agentes e alertas críticos aparecem."]);
            return;
        }
        on = false;
        const min = Math.round((Date.now() - since) / 60000);
        const apps = Object.keys(heldApps).sort((a, b) => heldApps[b] - heldApps[a])
                           .map(a => a + " (" + heldApps[a] + ")").join(", ");
        Quickshell.execDetached(["notify-send", "-a", "Foco", "Modo foco desligado · " + min + " min",
            held ? held + " notificação(ões) silenciada(s): " + apps + ". Estão no histórico (Super+X)."
                 : "Nada foi silenciado."]);
    }

    IpcHandler {
        target: "focus"
        function toggle(): void { root.toggle(); }
        function status(): string { return root.on ? "on " + root.held : "off"; }
    }
}
