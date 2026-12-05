import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import "ui" as Widgets

Panel {
    implicitWidth: 410
    implicitHeight: 440

    Widgets.NotificationCenter {
        id: center
        anchors.fill: parent
    }

    // Демо по умолчанию. Для реального приёма используй отдельную сессию D-Bus.
    Loader {
        active: Quickshell.env("WIDGETS_LIVE_NOTIFICATIONS") === "1"
        sourceComponent: NotificationServer {
            bodySupported: true
            onNotification: note => center.add(note.appName, note.summary, note.body)
        }
    }
}
