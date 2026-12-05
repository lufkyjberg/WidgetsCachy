import QtQuick
import Quickshell.Services.Mpris
import "ui" as Widgets

Panel {
    id: panel
    implicitWidth: 375
    implicitHeight: 190
    anchors.top: false
    anchors.bottom: true
    margins.bottom: 16

    readonly property var players: Mpris.players.values
    readonly property var player: players.find(candidate => candidate.isPlaying)
                                  ?? players[0] ?? null

    Widgets.MediaControls {
        anchors.fill: parent
        track: panel.player ? panel.player.trackTitle || panel.player.identity : ""
        artist: panel.player?.trackArtist ?? ""
        playing: panel.player?.isPlaying ?? false
        canPlayPause: panel.player?.canTogglePlaying ?? false
        canPrevious: panel.player?.canGoPrevious ?? false
        canNext: panel.player?.canGoNext ?? false

        onPlayPauseRequested: panel.player?.togglePlaying()
        onPreviousRequested: panel.player?.previous()
        onNextRequested: panel.player?.next()
    }
}
