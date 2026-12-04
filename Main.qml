// Main application window
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs as QtDialogs
import QtQuick.Layouts

ApplicationWindow {
    id: root

    function mnemonicText(s) {
        let result = "";

        for (let i = 0; i < s.length; ++i) {
            if (s[i] === "&" && i + 1 < s.length) {
                if (s[i + 1] === "&") {
                    result += "&amp;";
                    ++i;
                } else {
                    result += "<u>" + s[++i] + "</u>";
                }
            } else {
                result += s[i]
                    .replace(/&/g, "&amp;")
                    .replace(/</g, "&lt;")
                    .replace(/>/g, "&gt;");
            }
        }
        return result;
    }

    title: qsTr("CTsoftware")
    width: 640
    height: 480
    minimumWidth: 640
    minimumHeight: 480
    visible: true
    color: "#101820"

    // Keep the original application typography and dimensions.
    font.family: "Segoe UI"
    font.pixelSize: 12

    // A consistent palette for menus, dialogs, and controls.
    palette {
        window: "#17212b"
        windowText: "#e8edf2"
        base: "#202c38"
        alternateBase: "#263442"
        text: "#e8edf2"
        button: "#263442"
        buttonText: "#e8edf2"
        highlight: "#167d9a"
        highlightedText: "#ffffff"
        toolTipBase: "#263442"
        toolTipText: "#ffffff"
    }

    menuBar: MenuBar {
        id: appMenuBar
        implicitHeight: 20
        height: 20
        padding: 0
        font: root.font

        background: Rectangle {
            color: "#18232e"
            border.color: "#2c3b49"
            border.width: 1
        }

        delegate: MenuBarItem {
            id: menuBarItem

            implicitHeight: 20
            height: 20
            padding: 0
            leftPadding: 8
            rightPadding: 8
            font: root.font

            contentItem: Text {
                text: root.mnemonicText(menuBarItem.text)
                textFormat: Text.StyledText
                font: menuBarItem.font
                color: menuBarItem.enabled ? "#e8edf2" : "#71808e"
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                elide: Text.ElideRight
                renderType: Text.NativeRendering
            }

            background: Rectangle {
                radius: 3
                color: menuBarItem.highlighted || menuBarItem.hovered
                       ? "#304252" : "transparent"
            }
        }

        Menu {
            id: fileMenu
            title: qsTr("&File")
            topPadding: 3
            bottomPadding: 3

            background: Rectangle {
                implicitWidth: 150
                color: "#202c38"
                border.color: "#405365"
                radius: 4
            }

            delegate: MenuItem {
                id: fileMenuItem
                implicitHeight: 20
                height: 20
                padding: 0
                leftPadding: 9
                rightPadding: 12
                font: root.font

                contentItem: Text {
                    text: root.mnemonicText(fileMenuItem.text)
                    textFormat: Text.StyledText
                    font: fileMenuItem.font
                    color: fileMenuItem.enabled ? "#e8edf2" : "#71808e"
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    renderType: Text.NativeRendering
                }

                background: Rectangle {
                    radius: 2
                    color: fileMenuItem.highlighted ? "#167d9a" : "transparent"
                }
            }

            MenuItem {
                id: saveListItem
                text: qsTr("Save list")
                implicitHeight: 20
                height: 20
                padding: 0
                leftPadding: 9
                rightPadding: 12
                font: root.font

                contentItem: Text {
                    text: root.mnemonicText(saveListItem.text)
                    textFormat: Text.StyledText
                    font: saveListItem.font
                    color: saveListItem.enabled ? "#e8edf2" : "#71808e"
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    renderType: Text.NativeRendering
                }

                background: Rectangle {
                    radius: 2
                    color: saveListItem.highlighted ? "#167d9a" : "transparent"
                }

                onTriggered: saveDialog.open()
            }

            MenuItem {
                id: loadListItem
                text: qsTr("Load list")
                implicitHeight: 20
                height: 20
                padding: 0
                leftPadding: 9
                rightPadding: 12
                font: root.font

                contentItem: Text {
                    text: root.mnemonicText(loadListItem.text)
                    textFormat: Text.StyledText
                    font: loadListItem.font
                    color: loadListItem.enabled ? "#e8edf2" : "#71808e"
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    renderType: Text.NativeRendering
                }

                background: Rectangle {
                    radius: 2
                    color: loadListItem.highlighted ? "#167d9a" : "transparent"
                }

                onTriggered: loadDialog.open()
            }

            MenuSeparator {
                implicitHeight: 6
                height: 6
                padding: 0

                contentItem: Rectangle {
                    implicitHeight: 1
                    height: 1
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#405365"
                }
            }

            MenuItem {
                id: exitMenuItem
                text: qsTr("&Exit")
                implicitHeight: 20
                height: 20
                padding: 0
                leftPadding: 9
                rightPadding: 12
                font: root.font

                contentItem: Text {
                    text: root.mnemonicText(exitMenuItem.text)
                    textFormat: Text.StyledText
                    font: exitMenuItem.font
                    color: exitMenuItem.enabled ? "#e8edf2" : "#71808e"
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    renderType: Text.NativeRendering
                }

                background: Rectangle {
                    radius: 2
                    color: exitMenuItem.highlighted ? "#167d9a" : "transparent"
                }

                onTriggered: root.close()
            }
        }

        Menu {
            title: qsTr("&Help")
            topPadding: 3
            bottomPadding: 3

            background: Rectangle {
                implicitWidth: 150
                color: "#202c38"
                border.color: "#405365"
                radius: 4
            }

            delegate: MenuItem {
                id: helpMenuItem
                implicitHeight: 20
                height: 20
                padding: 0
                leftPadding: 9
                rightPadding: 12
                font: root.font

                contentItem: Text {
                    text: root.mnemonicText(helpMenuItem.text)
                    textFormat: Text.StyledText
                    font: helpMenuItem.font
                    color: helpMenuItem.enabled ? "#e8edf2" : "#71808e"
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    renderType: Text.NativeRendering
                }

                background: Rectangle {
                    radius: 2
                    color: helpMenuItem.highlighted ? "#167d9a" : "transparent"
                }
            }

            MenuItem {
                text: qsTr("About...")
                onTriggered: aboutBox.open()
            }
        }
    }

    // These dialogs are connected to the existing File menu actions.
    // Actual serialization/loading is not implemented in the supplied project.
    QtDialogs.FileDialog {
        id: saveDialog
        title: qsTr("Save list")
        fileMode: QtDialogs.FileDialog.SaveFile
        nameFilters: [qsTr("Text files (*.txt)"), qsTr("All files (*)")]
        onAccepted: console.log("Save destination:", selectedFile)
    }

    QtDialogs.FileDialog {
        id: loadDialog
        title: qsTr("Load list")
        fileMode: QtDialogs.FileDialog.OpenFile
        nameFilters: [qsTr("Text files (*.txt)"), qsTr("All files (*)")]
        onAccepted: console.log("Selected file:", selectedFile)
    }

    Dialog {
        id: aboutBox
        title: qsTr("About CTsoftware")
        modal: true
        anchors.centerIn: Overlay.overlay
        width: 280
        standardButtons: Dialog.Ok

        contentItem: ColumnLayout {
            spacing: 8

            Label {
                text: qsTr("CTsoftware")
                font.family: root.font.family
                font.pixelSize: 16
                font.bold: true
                color: "#e8edf2"
            }

            Label {
                Layout.fillWidth: true
                text: qsTr("Curve-tracer control and measurement interface.")
                font: root.font
                color: "#c6d1da"
                wrapMode: Text.WordWrap
            }
        }

        background: Rectangle {
            color: "#202c38"
            border.color: "#405365"
            radius: 6
        }
    }

    MScreen {
        anchors.fill: parent
    }
}
