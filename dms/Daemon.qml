import QtQuick
import Quickshell.Io
import qs.Modules.Plugins
import qs.Widgets

// Runs once per shell, so there is one notification even with several bars.
PluginComponent {
    id: root

    property string binary: pluginData.binary || "islamic-prayer-timings"
    property string latitude: pluginData.latitude || ""
    property string longitude: pluginData.longitude || ""

    PluginGlobalVar {
        id: prayerState
        varName: "state"
        defaultValue: null
    }

    Process {
        id: proc
        command: {
            const cmd = [root.binary, "--daemon"];
            if (root.latitude && root.longitude)
                cmd.push("--lat", root.latitude, "--long", root.longitude);
            return cmd;
        }
        stdout: SplitParser {
            onRead: line => {
                try {
                    prayerState.set(JSON.parse(line));
                } catch (e) {
                    // not JSON (e.g. "Created default config")
                }
            }
        }
        onCommandChanged: running = false // the timer restarts it
    }

    // Starts the program, and restarts it if it stops
    Timer {
        interval: 3000
        repeat: true
        running: !proc.running
        onTriggered: proc.running = true
    }

    Component.onCompleted: proc.running = true
}
