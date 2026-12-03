import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects


Item {
    anchors.fill: parent
    property real roundness: 1
    property string home: Quickshell.env("HOME")

    Rectangle {
        id: avatarMask
        anchors.fill: parent
        radius: ( parent.width / 2 ) * roundness
    }
    Image {
        anchors.fill: parent
        source: "file://" + home + "/.face"
        fillMode: Image.PreserveAspectCrop
        layer.enabled: true
        mipmap: true 
        smooth: true
        layer.effect: OpacityMask {
            maskSource: avatarMask
        }
    }
}