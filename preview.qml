import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "ui" as Widgets

ApplicationWindow {
    visible: true
    width: 460
    height: 480
    minimumWidth: 400
    minimumHeight: 420
    title: "Примеры виджетов"
    Material.theme: Material.Dark

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 12

        TabBar {
            id: tabs
            Layout.fillWidth: true
            TabButton { text: "Уведомления" }
            TabButton { text: "Настройки" }
            TabButton { text: "Плеер" }
            TabButton { text: "Часы" }
        }

        StackLayout {
            currentIndex: tabs.currentIndex
            Layout.fillWidth: true
            Layout.fillHeight: true

            Widgets.NotificationCenter {
                Component.onCompleted: add("Система", "Пример уведомления", "Карточки можно добавлять и удалять.")
            }
            Widgets.QuickSettings {
                onVolumeRequested: value => volume = value
                onMuteRequested: muted = !muted
                onWifiRequested: wifiOn = !wifiOn
            }
            Widgets.MediaControls {
                property int currentTrack: 0
                property var tracks: ["Демо-трек 1", "Демо-трек 2", "Демо-трек 3"]
                track: tracks[currentTrack]
                artist: "Пример данных"
                canPlayPause: true
                canPrevious: true
                canNext: true
                onPlayPauseRequested: playing = !playing
                onPreviousRequested: currentTrack = (currentTrack + tracks.length - 1) % tracks.length
                onNextRequested: currentTrack = (currentTrack + 1) % tracks.length
            }
            Widgets.Clock {}
        }
    }
}
