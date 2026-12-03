import Quickshell
import Quickshell.Wayland
import QtQuick
import "../themes"
import "../widgets"

PanelWindow {
    id: root

    property bool deployed: false
	signal closeRequested()
	visible: deployed

    color: "transparent"
    
    anchors {
      	top: true
      	bottom: true
      	left: true
    	right: true
  	}

  	aboveWindows: true
  	exclusiveZone: 0
  	WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: deployed ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

  	Rectangle {
		anchors.centerIn: parent

		focus: deployed
		radius: Ui.radius

    	width: 262
    	height: 144
    	
    	color: Colors.base1
		
		Keys.onPressed: (event)=> {
        	if (event.key == Qt.Key_Escape) {
				closeRequested()
            	event.accepted = true;
        	}
    	}
		Item {
			anchors.fill: parent
			Rectangle {
      			id: powerWidget
      			anchors.horizontalCenter: parent.horizontalCenter
      			anchors.top: parent.top
				radius: Ui.radius
      			color: "Transparent"
      			width: 256
      			height: 96
      			Power { }
    		}
    		Rectangle {
      			anchors.horizontalCenter: parent.horizontalCenter
      			anchors.top: powerWidget.bottom
				radius: Ui.radius
      			color: "Transparent"
      			width: 256
      			height: 32
      			Energy { }
    		}
		}
    	
  	}
}
