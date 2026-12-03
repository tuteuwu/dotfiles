import Quickshell
import QtQuick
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
    
    deployed: mouseArea.containsMouse
    mask: Region { item: box }
    
    Rectangle {
        id: box
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        width: deployed ? 512 : 256
        height: deployed ? 512 : 32

        bottomLeftRadius: Ui.radius
        bottomRightRadius: Ui.radius

        color: Colors.base1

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
                                margins: Ui.margins1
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
                HorizontalLine { anchors.top: chillZone.bottom; anchors.topMargin: Ui.margins2}
            }
        }

    }
}
