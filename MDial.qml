import QtQuick
import QtQuick.Controls
import QtQuick.Templates as T

Item {
    id: root

    implicitWidth: 80
    implicitHeight: 104

    // Public properties
    property alias from: dial.from
    property alias to: dial.to
    property alias value: dial.value
    property alias stepSize: dial.stepSize
    property alias model: labels.model
    property alias dtext: text1.text

    property alias startAngle: dial.startAngle
    property alias endAngle: dial.endAngle
    property alias angle: dial.angle
    property alias position: dial.position

    property alias hovered: dial.hovered
    property alias pressed: dial.pressed

    property alias snapMode: dial.snapMode
    property alias live: dial.live

    // Appearance
    property url faceSource: "images/knob_shade.svg"
    property color labelColor: "#ffffff"
    property color indicatorColor: "#353637"
    property real labelFontSize: 18
    property real labelRatio: 0.63
    property real pointerRatio: 0.36
    property real captionHeight: 24

    property url indicatorSource: "images/Figure_1.png"
    property real indicatorWidth: 20
    property real indicatorHeight: 40

    property url hubSource: "images/knob.svg"
    property real hubSize: 80
    property color hubColor: "#353637"

    // Width / height ratio of the dial face
    property real aspectRatio: 1.0

    readonly property real dialWidth: Math.max(0, Math.min(
        width, (height - captionHeight) * aspectRatio))

    readonly property real dialHeight: aspectRatio > 0 ?
        dialWidth / aspectRatio : 0

    T.Dial {
        id: dial

        x: (root.width - root.dialWidth) / 2
        y: (root.height - root.captionHeight - root.dialHeight) / 2

        width: root.dialWidth
        height: root.dialHeight

        from: 1
        to: 10
        stepSize: 1

        startAngle: -140
        endAngle: 140

        snapMode: T.Dial.SnapAlways
        live: false
        hoverEnabled: true

        // Animated indicator
        property real animatedAngle: angle

        onAngleChanged: {
            animatedAngle = angle
        }

        Behavior on animatedAngle {
            SpringAnimation {
                spring: 0.5
                damping: 0.15
            }
        }

        // Dial face
        background: Item {
            id: face

            // Scale labels
            Repeater {
                id: labels

                model: [1, 3, 5, 7]

                delegate: Text {
                    required property int index
                    required property var modelData

                    width: 32
                    height: 24

                    color: root.labelColor
                    font.pixelSize: root.labelFontSize

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    text: "" + modelData

                    readonly property real a: (
                        dial.startAngle +
                        index * (dial.endAngle - dial.startAngle) /
                        Math.max(1, labels.count - 1)
                    ) * Math.PI / 180

                    readonly property real r:
                        Math.min(face.width, face.height) * root.labelRatio

                    x: face.width / 2 + r * Math.sin(a) - width / 2
                    y: face.height / 2 - r * Math.cos(a) - height / 2
                }
            }
        }

        // Custom indicator — rotating knob and needle
        handle: Item {
            id: handle

            x: dial.background.x
            y: dial.background.y
            width: dial.background.width
            height: dial.background.height

            z: 1

            transform: Rotation {
                angle: dial.animatedAngle
                origin.x: handle.width / 2
                origin.y: handle.height / 2
            }

            // Needle
            Image {
                id: needle

                width: root.indicatorWidth
                height: root.indicatorHeight

                x: (handle.width - width) / 2
                y: handle.height / 2 - height

                source: root.indicatorSource
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            // Rotating knob
            Image {
                id: hub

                width: root.hubSize
                height: root.hubSize

                anchors.centerIn: parent

                source: root.hubSource
                fillMode: Image.PreserveAspectFit
                smooth: true
                visible: root.hubSource != ""
                MouseArea {
                    anchors.fill: parent
                    acceptedButtons: "NoButton"
                    cursorShape: root.pressed ? "ClosedHandCursor" : "OpenHandCursor"
                }
            }
        }
    }

    // Stationary shading overlay — above the rotating knob
    Image {
        id: faceShade

        width: root.hubSize
        height: root.hubSize

        x: dial.x + (dial.width - width) / 2
        y: dial.y + (dial.height - height) / 2

        source: root.faceSource
        fillMode: Image.PreserveAspectFit
        smooth: true
        visible: root.faceSource != ""
        opacity: 0.6

        z: 2
    }

    // Caption
    Text {
        id: text1

        anchors.bottom: parent.bottom
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        width: parent.width
        height: root.captionHeight

        color: "#ffffff"
        text: qsTr("Text")
        font.pixelSize: 20
    }
}
