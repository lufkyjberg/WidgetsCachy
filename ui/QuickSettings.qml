import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Card {
    id: settings

    property real volume: 0.45
    property bool muted: false
    property bool wifiOn: true
    property bool audioAvailable: true
    property bool wifiAvailable: true
    signal volumeRequested(real value)
    signal muteRequested()
    signal wifiRequested()

    ColumnLayout {
        anchors.fill: parent
        spacing: 10

        Label {
            text: "Быстрые настройки"
            font.pixelSize: 19
            font.bold: true
        }

        Label {
            text: !settings.audioAvailable ? "Аудиовыход не найден"
                  : settings.muted ? "Звук выключен"
                  : "Громкость · " + Math.round(volumeSlider.value * 100) + "%"
        }

        Slider {
            id: volumeSlider
            Layout.fillWidth: true
            enabled: settings.audioAvailable
            from: 0
            to: 1
            value: settings.volume
            onMoved: settings.volumeRequested(value)
        }

        RowLayout {
            Button {
                enabled: settings.audioAvailable
                text: settings.muted ? "Включить звук" : "Выключить звук"
                onClicked: settings.muteRequested()
            }
            Button {
                enabled: settings.wifiAvailable
                text: !settings.wifiAvailable ? "Wi-Fi недоступен"
                      : settings.wifiOn ? "Wi-Fi включён" : "Wi-Fi выключен"
                onClicked: settings.wifiRequested()
            }
        }

        Item { Layout.fillHeight: true }
    }
}
