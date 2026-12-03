import Quickshell
import QtQuick
import QtQuick.Shapes
import "../widgets"
import "../themes"

PanelWindow {
    id: root
    required property var modelData
    screen: modelData

    anchors {
        top: true
        left: true
        right: true
    } 
    margins {
        top: 0
        bottom: 0
        left: Ui.margins1
        right: Ui.margins1
    }
    color: "Transparent"
    implicitHeight: 32

    Rectangle {
        id: barWorkspaces

        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        bottomLeftRadius: Ui.radius
        bottomRightRadius: Ui.radius

        height: parent.height
        width: 256

        color: Colors.base0
        
        Workspace {
            id: workspaceWidget
            barScreen: modelData
        }
    }

    Island {
        anchorWindow: root
    }
}