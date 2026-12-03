import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects
import Quickshell.Io
import "../themes"


Item {
    anchors.fill: parent
    property string wm: Quickshell.env("XDG_CURRENT_DESKTOP")
    property string host
    property var distro
    property var shell
    property var uptime

    Process {
        command: ["sh", "-c", "grep PRETTY_NAME /etc/os-release | cut -d'\"' -f2"]
        running: true
        stdout: SplitParser {
            onRead: data => distro = data.trim()
        }
    }
    Process {
        command: ["uname", "-n"]
        running: true
        stdout: SplitParser {
            onRead: data => host = data.trim()
        }
    }
    Process {
        command: ["sh", "-c", "basename $SHELL"]
        running: true
        stdout: SplitParser {
            onRead: data => shell = data.trim()
        }
    }
    Process {
        id: uptimePrcs
        command: ["sh", "-c", "cat /proc/uptime | cut -d' ' -f1"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                let s = Math.floor(Number(data))
                uptime = Math.floor(s / 3600) + " h, " +
                         Math.floor((s % 3600) / 60) + " m"
            }
        }
    }
    Timer {
        interval: 60000
        running: true
        repeat: true
        onTriggered: uptimePrcs.running = true
    }

    
    Text {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: Ui.margins2

        color: Colors.text
        font.family: Fonts.text
        font.pixelSize: Fonts.size1
        horizontalAlignment: Text.AlignRight
        
        text: distro + " - \n" + shell + " - \n" + wm + " - 󰨇\n" + uptime + " - 󰔟\n"
    }
    Text {
        anchors.left: parent.left
        anchors.bottom: parent.bottom

        color: Colors.text
        font.family: Fonts.text
        font.pixelSize: Fonts.size1
        horizontalAlignment: Text.AlignRight
        
        text: "host "
    }
}