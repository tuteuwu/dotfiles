import Quickshell
import QtQuick
import Quickshell.Io
import "../themes"

Item {
    id: root
    anchors.fill: parent

    Row {
        padding: 16
        spacing: 16
        Rectangle {
            id: poweroff
            width: 64
            height: 64
            color: Colors.surface0
            border.width: 2
            border.color: Colors.text
            Text {
                anchors.centerIn: parent
                color: Colors.text
                font.pixelSize: Fonts.size2
                font.family: Fonts.symbols
                horizontalAlignment: Text.AlignHCenter
                text: "󰐥"
            }
            MouseArea {
                id: power
                anchors.fill: parent
                hoverEnabled: true
                onClicked: poweroffProc.running = true
            }
            Process {
                id: poweroffProc
                command: ["systemctl", "poweroff"]
            }
            KeyNavigation.right: reboot
            KeyNavigation.backtab: reboot
            KeyNavigation.tab: reboot
            KeyNavigation.left: logout
        }
        Rectangle {
            id: reboot
            width: 64
            height: 64
            color: Colors.surface0
            border.width: 2
            border.color: Colors.text
            Text {
                anchors.centerIn: parent
                color: Colors.text
                font.pixelSize: Fonts.size2
                font.family: Fonts.symbols
                horizontalAlignment: Text.AlignHCenter
                text: "󰑙"
            }
            MouseArea {
                id: restart
                anchors.fill: parent
                hoverEnabled: true
                onClicked: restartProc.running = true
            }
            Process {
                id: restartProc
                command: ["systemctl", "reboot"]
            }
            KeyNavigation.right: logout
            KeyNavigation.backtab: logout
            KeyNavigation.tab: logout
            KeyNavigation.left: poweroff
        }
        Rectangle {
            id: logout
            width: 64
            height: 64
            color: Colors.surface0
            border.width: 2
            border.color: Colors.text
            Text {
                anchors.centerIn: parent
                color: Colors.text
                font.pixelSize: Fonts.size2
                font.family: Fonts.symbols
                horizontalAlignment: Text.AlignHCenter
                text: "󰗽"
            }
            MouseArea {
                id: logOut
                anchors.fill: parent
                hoverEnabled: true
                onClicked: logOutProc.running = true
            }
            Process {
                id: logOutProc
                command: ["systemctl", "terminate-user", "$USER"]
            }
            KeyNavigation.right: poweroff
            KeyNavigation.backtab: poweroff
            KeyNavigation.tab: poweroff
            KeyNavigation.left: reboot
        }
    }
}