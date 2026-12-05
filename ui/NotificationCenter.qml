pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Card {
    id: center

    function add(app, summary, body) {
        history.insert(0, {
            sourceApp: app || "Приложение",
            summary: summary || "Уведомление",
            description: body || "",
            time: Qt.formatTime(new Date(), "HH:mm")
        })
        if (history.count > 30)
            history.remove(history.count - 1)
    }

    ListModel { id: history }

    ColumnLayout {
        anchors.fill: parent
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            Label {
                text: "Уведомления · " + history.count
                font.pixelSize: 19
                font.bold: true
                Layout.fillWidth: true
            }
            Button {
                text: "Очистить"
                enabled: history.count > 0
                onClicked: history.clear()
            }
        }

        Label {
            visible: history.count === 0
            text: "Пока пусто"
            color: "#a8b3bd"
        }

        ListView {
            id: list
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            model: history
            spacing: 8
            ScrollBar.vertical: ScrollBar {}

            delegate: Rectangle {
                id: entry
                required property string sourceApp
                required property string summary
                required property string description
                required property string time
                required property int index

                width: list.width - 10
                height: content.implicitHeight + 20
                color: "#2c333c"
                radius: 10

                ColumnLayout {
                    id: content
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 2

                    RowLayout {
                        Layout.fillWidth: true
                        Label {
                            text: entry.sourceApp + " · " + entry.time
                            textFormat: Text.PlainText
                            elide: Text.ElideRight
                            color: "#9bcfc3"
                            Layout.fillWidth: true
                        }
                        ToolButton {
                            text: "×"
                            Accessible.name: "Убрать уведомление"
                            onClicked: history.remove(entry.index)
                        }
                    }
                    Label {
                        text: entry.summary
                        textFormat: Text.PlainText
                        wrapMode: Text.Wrap
                        maximumLineCount: 2
                        elide: Text.ElideRight
                        font.bold: true
                        Layout.fillWidth: true
                    }
                    Label {
                        visible: entry.description.length > 0
                        text: entry.description
                        textFormat: Text.PlainText
                        wrapMode: Text.Wrap
                        maximumLineCount: 3
                        elide: Text.ElideRight
                        Layout.fillWidth: true
                    }
                }
            }
        }

        Button {
            text: "Добавить пример"
            onClicked: center.add("Демо", "Загрузка завершена", "Пример карточки уведомления.")
        }
    }
}
