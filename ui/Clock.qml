import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Card {
    id: clock
    property date now: new Date()
    property string timeFormat: "HH:mm"

    Timer {
        interval: 1000
        running: clock.visible
        repeat: true
        onTriggered: clock.now = new Date()
    }

    CheckBox {
        anchors.
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 0

        Label {
            Layout.alignment: Qt.AlignHCenter
            font.pixelSize: 54
            font.bold: true
            text: Qt.formatTime(clock.now, clock.timeFormat)
        }
        Label {
            Layout.alignment: Qt.AlignHCenter
            color: "#a8b3bd"
            text: clock.now.toLocaleDateString(Qt.locale("ru_RU"), "dddd, d MMMM")
        }
    }
}
