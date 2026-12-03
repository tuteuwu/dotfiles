import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects
import Quickshell.Io
import "../themes"


Item {
    anchors.fill: parent
    property string user: Quickshell.env("USER")
    property string day

    Process {
        command: ["sh", "-c", "date +\"%A %d/%m/%y\""]
        running: true
        stdout: SplitParser {
            onRead: data => day = data.trim()
        }
    }
    Text {
        id: welcome
        anchors {
            top: parent.top
            horizontalCenter: parent.horizontalCenter
            topMargin: Ui.margins0
        }

        color: Colors.text
        font.family: Fonts.text
        font.pixelSize: Fonts.size2
        
        
        text: "Welcome Back!"
    }
    
    Text {
        anchors.left: parent.left
        anchors.top: welcome.bottom
        anchors.margins: Ui.margins0

        color: Colors.text
        font.family: Fonts.text
        font.pixelSize: Fonts.size2
        
        text: "> " + user
    }
    Text {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: Ui.margins0

        color: Colors.text
        font.family: Fonts.text
        font.pixelSize: Fonts.size1
        
        text: "> " + day
    }
}