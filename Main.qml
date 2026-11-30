//import related modules
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
//window containing the application
ApplicationWindow {
    id: root
    menuBar: MenuBar {
    id : menuBar
    implicitHeight:  20
    delegate : MenuBarItem{
    height : 20
    }
    Keys.onPressed: function(event) {
    // switch(event.key){
    // case Qt.Key_F :
    //     fileMenu.open()
    //     console.log("hellio")
    //     break
    // default : break



    // }

    }
    Menu
    {

        title: "&File"
        id : fileMenu
        MenuItem
        {
            id: saveListItem
            text: "Save list"
            checkable: false
            height : 20
            enabled: true
            onTriggered:
            {
                console.log("Requesting to save the list")
                saveDialog.visible = true
            }
        }

        MenuItem
        {
            id: loadListItem
            text: "Load list"
            checkable: false
            enabled: true
            height : 20
            onTriggered:
            {
                console.log("Requesting to load a list")
                loadDialog.visible = true
            }
        }

        MenuSeparator{}

        MenuItem
        {
            id: exitAppItem
            text: "&Exit"
            checkable: false
            enabled: true
            height : 20
            onTriggered:
            {
                console.log("Requesting close app")
                root.close()
            }
        }

    }
    Menu
            {
                title: "&Help"

                MenuItem
                {
                    text: "About..."
                    height :20
                    onTriggered:
                    {
                        aboutBox.open()
                    }
                }
                Dialog {
                    id: aboutBox
                    popupType: "Window"
                    title: "About this Application"
                    modal: true
                    standardButtons: Dialog.Ok | Dialog.Cancel

                    contentItem: ColumnLayout {
                        spacing: 10

                        Label {
                            text: "CTsoftware"
                        }

                        TextField {
                            id: inputField
                            Layout.fillWidth: true
                            placeholderText: "Enter text..."
                        }
                    }

                    onAccepted: {
                        var savedText = inputField.text
                        console.log("Saved text:", savedText)

                        // Do whatever you want with savedText
                    }
                }
            }
    }
    width: 640
    height: 480
    visible: true
    minimumHeight: 480
    minimumWidth: 640
        MScreen{anchors.fill: parent}
    }
