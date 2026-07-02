import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root
    anchors.fill: parent

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: PlasmaCore.Units.gridUnit
        spacing: 12

        // ── Current schemes (read-only) ──
        Label {
            text: i18n("Color Schemes")
            font.bold: true
        }

        Label {
            text: i18n("This widget toggles between:")
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }

        RowLayout {
            spacing: 8
            Label {
                text: i18n("☀️  Day:  %1", plasmoid.configuration.colorSchemeA)
                font.italic: true
            }
            Label {
                text: i18n("🌙  Night: %1", plasmoid.configuration.colorSchemeB)
                font.italic: true
            }
        }

        Label {
            text: i18n("To change scheme names, edit the widget's config file manually.")
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            opacity: 0.6
        }

        // ── Separator ──
        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: theme.textColor
            opacity: 0.2
        }

        // ── Auto-switch section ──
        Label {
            text: i18n("Automatic Scheduling")
            font.bold: true
        }

        Label {
            text: i18n("When enabled, the widget auto-switches every 30 seconds based on time.")
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            opacity: 0.7
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 4
            rowSpacing: 4
            columnSpacing: 8

            // ── Enable switch ──
            Label { text: i18n("Enable:"); Layout.alignment: Qt.AlignRight }
            Switch {
                id: autoSwitch
                checked: plasmoid.configuration.autoSwitch
                Layout.columnSpan: 3
                onCheckedChanged: plasmoid.configuration.autoSwitch = checked
            }

            // ── Day start ──
            Label {
                text: i18n("Day starts at:")
                Layout.alignment: Qt.AlignRight
                enabled: autoSwitch.checked
            }
            SpinBox {
                id: dayH
                from: 0; to: 23
                value: plasmoid.configuration.dayStartHour
                editable: true
                enabled: autoSwitch.checked
                Layout.preferredWidth: 60
                onValueChanged: plasmoid.configuration.dayStartHour = value
            }
            Label {
                text: "h"
                enabled: autoSwitch.checked
            }
            SpinBox {
                id: dayM
                from: 0; to: 59
                value: plasmoid.configuration.dayStartMinute
                editable: true
                enabled: autoSwitch.checked
                Layout.preferredWidth: 60
                stepSize: 5
                onValueChanged: plasmoid.configuration.dayStartMinute = value
            }

            // ── Night start ──
            Label {
                text: i18n("Night starts at:")
                Layout.alignment: Qt.AlignRight
                enabled: autoSwitch.checked
            }
            SpinBox {
                id: nightH
                from: 0; to: 23
                value: plasmoid.configuration.nightStartHour
                editable: true
                enabled: autoSwitch.checked
                Layout.preferredWidth: 60
                onValueChanged: plasmoid.configuration.nightStartHour = value
            }
            Label {
                text: "h"
                enabled: autoSwitch.checked
            }
            SpinBox {
                id: nightM
                from: 0; to: 59
                value: plasmoid.configuration.nightStartMinute
                editable: true
                enabled: autoSwitch.checked
                Layout.preferredWidth: 60
                stepSize: 5
                onValueChanged: plasmoid.configuration.nightStartMinute = value
            }

            Item { Layout.fillWidth: true; Layout.columnSpan: 4 }

            Label {
                text: i18n("Current time:")
                Layout.alignment: Qt.AlignRight
            }
            Label {
                text: {
                    var n = new Date()
                    var h = n.getHours()
                    var m = n.getMinutes()
                    return (h < 10 ? "0"+h : h) + ":" + (m < 10 ? "0"+m : m)
                }
                font.bold: true
                Layout.columnSpan: 3
            }
        }

        Item { Layout.fillHeight: true }
    }
}
