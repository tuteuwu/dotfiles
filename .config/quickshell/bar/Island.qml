import Quickshell
import QtQuick
import Quickshell.Services.Pipewire
import "../themes"
import "../widgets"

PopupWindow {
    id: root
    required property var anchorWindow
    property var deployed
    visible: true
    anchor {
        window: anchorWindow
        adjustment: PopupAdjustment.None
        rect.x: anchorWindow.width / 2 - width / 2
    }

    implicitWidth: 1920
    implicitHeight: 1080

    color: "Transparent"
    
    deployed: boxHover.hovered
    mask: Region { item: box }
    
    Rectangle {
        id: box

        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        width: deployed ? 512 : 256
        height: deployed ? 512 : 32

        Behavior on width { NumberAnimation {
            duration: Ui.animationSpeed0; easing.type: animationEasing0
        } }
        Behavior on height { NumberAnimation {
            duration: Ui.animationSpeed0; easing.type: animationEasing0
        } }

        bottomLeftRadius: Ui.radius
        bottomRightRadius: Ui.radius

        color: Colors.base1

        HoverHandler {
            id: boxHover
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.NoButton
        }

        Item {
            id: topClock
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: 128
            height: 32
            Clock { }
        }

        Item {
            clip: true
            anchors {
                top: topClock.bottom
                right: parent.right
                left: parent.left
                bottom: parent.bottom
            }
            visible: deployed
            Rectangle {
                id: subMenuTopLayer
                anchors {
                    fill: parent
                    bottomMargin: Ui.margins2
                    leftMargin: Ui.margins2
                    rightMargin: Ui.margins2
                }   
                radius: Ui.radius
                color: Colors.base0
                Item {
                    id: chillZone

                    anchors {
                        left: parent.left
                        right: parent.right
                        top: parent.top
                    }
                    height: 128 + Ui.margins2

                    Item {
                        id: pfp
                        anchors {
                            left: parent.left
                            top: parent.top
                            margins: Ui.margins2
                        }
                        width: 128
                        height: 128
                        Pfp { roundness: 1 }
                    }
                    Rectangle {
                        anchors {
                            right: shortSysInfo.left
                            left: pfp.right
                            top: parent.top
                            margins: Ui.margins2
                        }
                        VerticalLine { id: vline0; anchors.topMargin: 0; anchors.bottomMargin: 0 }
                        height: 128
                        color: "Transparent"
                        Item {
                            anchors {
                                right: parent.right
                                left: vline0.right
                                top: parent.top
                                bottom: parent.bottom
                                leftMargin: Ui.margins2
                                rightMargin: Ui.margins2
                            }
                            Welcome { }
                        }
                    }
                    Item {
                        id: shortSysInfo
                        anchors {
                            right: parent.right
                            top: parent.top
                            margins: Ui.margins2
                        }
                        width: 128
                        height: 128

                        ShortSystem { }
                    }
                }
                HorizontalLine { id: topSeparator; anchors.top: chillZone.bottom; anchors.margins: Ui.margins2 }
                Item {
                    id: volumeZone

                    anchors {
                        left: parent.left
                        right: parent.right
                        top: topSeparator.bottom
                        leftMargin: Ui.margins2
                        rightMargin: Ui.margins2
                    }
                    height: 128

                    Item {
                        anchors.fill: parent
                        Item {
                            anchors {
                                left: parent.left
                                right: parent.right
                                top: parent.top
                                margins: Ui.margins1
                            }
                            height: 64
                            VolumeSlider {
                                id: audioInputSlider
                                device: Pipewire.defaultAudioSink
                                icon: "󰋋"
                                iconMuted: "󰟎"
                            }
                        }
                        Item {
                            anchors {
                                left: parent.left
                                right: parent.right
                                bottom: parent.bottom
                                margins: Ui.margins1
                            }
                            height: 64
                            VolumeSlider {
                                id: audioOutputSlider
                                device: Pipewire.defaultAudioSource
                                icon: "󰍬"
                                iconMuted: "󰍭"
                            }
                        }
                        
                    }
                }
                HorizontalLine { id: midSeparator; anchors.top: volumeZone.bottom; anchors.margins: Ui.margins2; anchors.topMargin: 0 }
            }
        }

    }
}
