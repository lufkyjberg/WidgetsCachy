import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material

Pane {
    padding: 16
    Material.theme: Material.Dark
    Material.accent: "#8ccfc1"
    palette.windowText: "#eff1f3"
    palette.text: "#eff1f3"

    background: Rectangle {
        radius: 16
        color: "#20252c"
        border.color: "#404a54"
    }
}
