import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Card {
    id: media

    property string track: ""
    property string artist: ""
    property bool playing: false
    property bool canPlayPause: false
    property bool canPrevious: false
    property bool canNext: false
    signal playPauseRequested()
    signal previousRequested()
    signal nextRequested()

    ColumnLayout {
        anchors.fill: parent
        spacing: 8

        Label {
            text: "Плеер"
            font.pixelSize: 19
            font.bold: true
        }
        Label {
            text: media.track || "Открой плеер или запусти трек"
            textFormat: Text.PlainText
            font.pixelSize: 16
            elide: Text.ElideRight
            Layout.fillWidth: true
        }
        Label {
            text: media.artist
            textFormat: Text.PlainText
            color: "#a8b3bd"
            visible: text.length > 0
            elide: Text.ElideRight
            Layout.fillWidth: true
        }
        RowLayout {
            Button {
                text: "Назад"
                enabled: media.canPrevious
                onClicked: media.previousRequested()
            }
            Button {
                text: media.playing ? "Пауза" : "Играть"
                enabled: media.canPlayPause
                onClicked: media.playPauseRequested()
            }
            Button {
                text: "Дальше"
                enabled: media.canNext
                onClicked: media.nextRequested()
            }
        }
        Item { Layout.fillHeight: true }
    }
}
