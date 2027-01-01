import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import QtQuick
import Qt5Compat.GraphicalEffects
import QtQuick.Controls
import "../themes"

Item {
    anchors.fill: parent

    property var device: Pipewire.defaultAudioSink
    property int volume: Math.round(device?.audio.volume * 100)

    property string icon: ""
    property string iconMuted: ""

    PwObjectTracker {
        objects: [device]
    }

    HoverHandler {
        id: hoverHandler
    }

    Rectangle {
        id: iconBox
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        radius: Ui.radius

        width: 32
        height: 32

        color: device.audio.muted ? Colors.surface0 : Colors.surface1

        Text {
            anchors.centerIn: parent
            color: Colors.subtext0
            font.pixelSize: Fonts.size2
            font.family: Fonts.symbols
            text: device.audio.muted ? iconMuted : icon
        }
        MouseArea {
            id: muteBotton
            anchors.fill: parent
            hoverEnabled: true
            onClicked: device.audio.muted = !device.audio.muted
        }
    }

    Slider {
        id: sinkSlider
        anchors {
            left: iconBox.right
            right: parent.right
            top: parent.top
            bottom: bottom
            verticalCenter: parent.verticalCenter
            margins: Ui.margins2
        }
        from: 0; to: 200
        value: device?.audio.volume * 100
        stepSize: 10
        snapMode: Slider.SnapAlways
        onMoved: {
            device.audio.volume = value / 100
        }

        background: Rectangle {
            x: sinkSlider.leftPadding
            y: sinkSlider.topPadding + sinkSlider.availableHeight / 2 - height / 2
            width: sinkSlider.availableWidth
            height: 4
            radius: Ui.radius
            color: Colors.text
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: sinkSlider.visualPosition * parent.width
                height: 4
                color: Colors.accent0
                radius: Ui.radiusz
            }
        }
        handle: Rectangle {
            x: sinkSlider.leftPadding + sinkSlider.visualPosition * (sinkSlider.availableWidth - width)
            y: sinkSlider.topPadding + sinkSlider.availableHeight / 2 - height / 2
            width: 8
            height: 24
            radius: Ui.radius
            color: Colors.accent0
            border.width: Ui.borderWidth
            border.color: Colors.base0
        }
    }
}
