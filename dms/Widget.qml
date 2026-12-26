import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginComponent {
    id: root

    PluginGlobalVar {
        id: prayerState
        varName: "state"
        defaultValue: null
    }

    readonly property bool showSeconds: pluginData.showSeconds ?? false
    // "Asr 01:23:45"
    readonly property var parts: prayerState.value ? prayerState.value.text.split(" ") : ["", "--:--:--"]
    readonly property string nextName: parts[0]
    readonly property string countdown: showSeconds ? parts[1] : parts[1].slice(0, 5)
    // "<hijri>\n\nFajr      :    04:12 AM\n..."
    readonly property var lines: prayerState.value ? prayerState.value.tooltip.split("\n") : []
    readonly property string hijri: lines.length && lines[0] !== "NULL" ? lines[0] : ""
    readonly property var prayers: lines.map(l => l.match(/^(\w+)\s*:\s*(.+)$/)).filter(m => m).map(m => ({
                "name": m[1],
                "time": m[2]
            }))

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingXS

            DankIcon {
                name: "mosque"
                size: root.iconSize
                color: Theme.primary
                anchors.verticalCenter: parent.verticalCenter
            }

            StyledText {
                text: root.nextName + " " + root.countdown
                font.pixelSize: root.textSize
                color: Theme.surfaceText
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    verticalBarPill: Component {
        Column {
            spacing: Theme.spacingXS

            DankIcon {
                name: "mosque"
                size: root.iconSize
                color: Theme.primary
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Repeater {
                model: root.countdown.split(":")

                StyledText {
                    text: modelData
                    font.pixelSize: root.textSize
                    color: Theme.surfaceText
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }

    popoutWidth: 320
    popoutContent: Component {
        PopoutComponent {
            headerText: root.nextName ? root.nextName + " in " + root.parts[1] : "Waiting for timings…"
            detailsText: root.hijri
            showCloseButton: true

            Column {
                width: parent.width
                spacing: Theme.spacingXS

                Repeater {
                    model: root.prayers

                    StyledRect {
                        readonly property bool isNext: modelData.name === root.nextName

                        width: parent.width
                        height: 36
                        radius: Theme.cornerRadius
                        color: isNext ? Theme.primary : "transparent"

                        StyledText {
                            text: modelData.name
                            color: parent.isNext ? Theme.onPrimary : Theme.surfaceText
                            anchors.left: parent.left
                            anchors.leftMargin: Theme.spacingM
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        StyledText {
                            text: modelData.time
                            color: parent.isNext ? Theme.onPrimary : Theme.surfaceText
                            anchors.right: parent.right
                            anchors.rightMargin: Theme.spacingM
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }
            }
        }
    }
}
