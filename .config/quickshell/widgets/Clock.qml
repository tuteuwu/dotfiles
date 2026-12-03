import Quickshell
import Quickshell.Io
import QtQuick
import "../themes"

Item {
    id: root
    anchors.fill: parent

    Process {
        id: dateProcess
        command: ["date", "+%H:%M"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: clock.text = this.text
        }
    }
    Text {
        id: clock
        anchors.centerIn: parent
        color: Colors.text
        font.pixelSize: Fonts.size2
        font.family: Fonts.text
    
        Timer {
            interval: 500
            running: true
            repeat: true
            onTriggered: dateProcess.running = true
        }
    }
}
