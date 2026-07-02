import QtQuick 2.15
import org.kde.plasma.core 2.0 as PlasmaCore
import org.kde.plasma.plasmoid 2.0

Item {
    id: root

    property string lastApplied: ""

    property string schemeA: plasmoid.configuration.colorSchemeA
    property string schemeB: plasmoid.configuration.colorSchemeB

    property string nextScheme: (lastApplied === "A") ? schemeB : schemeA

    // ═══════════════════════════════════════════════════════
    //  Command execution via DataEngine
    // ═══════════════════════════════════════════════════════
    PlasmaCore.DataSource {
        id: executable
        engine: "executable"
        connectedSources: []
        onNewData: {
            disconnectSource(sourceName)
        }
        function exec(cmd) {
            connectSource(cmd)
        }
    }

    function applyScheme(scheme, tag) {
        executable.exec("plasma-apply-colorscheme " + scheme)
        lastApplied = tag
    }

    function toggleColorScheme() {
        applyScheme(nextScheme, (lastApplied === "A") ? "B" : "A")
    }

    // ═══════════════════════════════════════════════════════
    //  Automatic time-based switching (every minute)
    // ═══════════════════════════════════════════════════════
    property int currentHour: -1
    property int currentMinute: 0

    Timer {
        id: autoTimer
        interval: 30000
        repeat: true
        onTriggered: {
            var now = new Date()
            currentHour = now.getHours()
            currentMinute = now.getMinutes()
            if (plasmoid.configuration.autoSwitch) {
                autoCheck()
            }
        }
    }

    Timer {
        id: initTimer
        interval: 2000
        repeat: false
        onTriggered: {
            if (plasmoid.configuration.autoSwitch) {
                currentHour = new Date().getHours()
                currentMinute = new Date().getMinutes()
                autoCheck()
            }
            autoTimer.running = true
        }
    }

    function autoCheck() {
        var now = currentHour * 60 + currentMinute
        var dayStart = plasmoid.configuration.dayStartHour * 60
                     + plasmoid.configuration.dayStartMinute
        var nightStart = plasmoid.configuration.nightStartHour * 60
                       + plasmoid.configuration.nightStartMinute

        var isDaytime
        if (dayStart < nightStart) {
            isDaytime = (now >= dayStart && now < nightStart)
        } else {
            isDaytime = (now >= dayStart || now < nightStart)
        }

        if (isDaytime && lastApplied !== "A") {
            applyScheme(schemeA, "A")
        } else if (!isDaytime && lastApplied !== "B") {
            applyScheme(schemeB, "B")
        }
    }

    // ═══════════════════════════════════════════════════════
    //  Panel button
    // ═══════════════════════════════════════════════════════
    Plasmoid.compactRepresentation: MouseArea {
        id: button
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: root.toggleColorScheme()

        PlasmaCore.IconItem {
            anchors.fill: parent
            anchors.margins: Math.round(Math.min(width, height) * 0.15)
            source: "preferences-desktop-color"
            active: button.containsMouse
        }

        Rectangle {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 2
            width: 8
            height: 8
            radius: 4
            color: "#4caf50"
            visible: plasmoid.configuration.autoSwitch
        }
    }

    Plasmoid.fullRepresentation: MouseArea {
        implicitWidth: PlasmaCore.Units.gridUnit * 8
        implicitHeight: PlasmaCore.Units.gridUnit * 6
        onClicked: root.toggleColorScheme()

        PlasmaCore.IconItem {
            anchors.centerIn: parent
            width: PlasmaCore.Units.iconSizes.medium
            height: PlasmaCore.Units.iconSizes.medium
            source: "preferences-desktop-color"
        }
    }

    Plasmoid.preferredRepresentation: Plasmoid.compactRepresentation

    function pad(n) { return n < 10 ? "0" + n : "" + n }

    Plasmoid.toolTipMainText: plasmoid.configuration.autoSwitch
        ? i18n("Color Scheme Toggler (auto)")
        : i18n("Color Scheme Toggler")

    Plasmoid.toolTipSubText: {
        if (plasmoid.configuration.autoSwitch && currentHour >= 0) {
            var now = currentHour * 60 + currentMinute
            var dH = plasmoid.configuration.dayStartHour
            var dM = plasmoid.configuration.dayStartMinute
            var nH = plasmoid.configuration.nightStartHour
            var nM = plasmoid.configuration.nightStartMinute
            var dayM = dH * 60 + dM
            var nightM = nH * 60 + nM

            var isDay
            var nextT
            if (dayM < nightM) {
                isDay = (now >= dayM && now < nightM)
                nextT = isDay ? (pad(nH) + ":" + pad(nM))
                              : (pad(dH) + ":" + pad(dM))
            } else {
                isDay = (now >= dayM || now < nightM)
                nextT = isDay ? (pad(nH) + ":" + pad(nM))
                              : (pad(dH) + ":" + pad(dM))
            }
            return i18n("Auto: %1 — next switch at %2",
                        isDay ? schemeA : schemeB, nextT)
        }
        return i18n("Click to apply %1 — currently %2",
                     root.nextScheme,
                     root.lastApplied === "A" ? root.schemeA : root.schemeB)
        }

    Component.onCompleted: {
        initTimer.start()
    }
    }
