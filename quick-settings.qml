import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire
import "ui" as Widgets

Panel {
    id: panel
    implicitWidth: 390
    implicitHeight: 205

    readonly property PwNode sink: Pipewire.defaultAudioSink
    property string wifiState: ""

    PwObjectTracker {
        objects: panel.sink ? [panel.sink] : []
    }

    Widgets.QuickSettings {
        id: controls
        anchors.fill: parent
        audioAvailable: panel.sink?.audio != null
        volume: panel.sink?.audio?.volume ?? 0
        muted: panel.sink?.audio?.muted ?? false
        wifiAvailable: panel.wifiState.length > 0 && !writeWifi.running
        wifiOn: panel.wifiState === "enabled"

        onVolumeRequested: value => {
            if (panel.sink?.audio)
                panel.sink.audio.volume = value
        }
        onMuteRequested: {
            if (panel.sink?.audio)
                panel.sink.audio.muted = !panel.sink.audio.muted
        }
        onWifiRequested: {
            writeWifi.command = ["nmcli", "radio", "wifi", controls.wifiOn ? "off" : "on"]
            writeWifi.running = true
        }
    }

    // LC_ALL делает результат nmcli предсказуемым на любой локали.
    Process {
        id: readWifi
        command: ["nmcli", "-t", "radio", "wifi"]
        environment: ({ "LC_ALL": "C" })
        stdout: StdioCollector {
            onStreamFinished: {
                const state = text.trim()
                panel.wifiState = state === "enabled" || state === "disabled" ? state : ""
            }
        }
    }

    Process {
        id: writeWifi
        onExited: code => {
            if (code !== 0)
                console.warn("nmcli: не удалось переключить Wi-Fi")
            if (!readWifi.running)
                readWifi.running = true
        }
    }

    Timer {
        interval: 2500
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: {
            if (!readWifi.running && !writeWifi.running)
                readWifi.running = true
        }
    }
}
