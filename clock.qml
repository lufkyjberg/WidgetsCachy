import QtQuick
import "ui" as Widgets

Panel {
    implicitWidth: 280
    implicitHeight: 130
    anchors.right: false
    anchors.left: true
    margins.left: 16

    Widgets.Clock {
        anchors.fill: parent
        timeFormat: "HH:mm"
    }
}
