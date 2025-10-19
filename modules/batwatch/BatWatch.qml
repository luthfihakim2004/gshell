import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.UPower

PanelWindow {
    id: battwatcher

    visible: lowBattery

    WlrLayershell.layer: WlrLayershell.Overlay
    WlrLayershell.exclusiveZone: 0

    anchors { bottom: true; right: true }
    implicitWidth: gif.width
    implicitHeight: gif.height
    color: "transparent"
    focusable: false

    property bool lowBattery: false
    readonly property int warnLevel: 100

    Timer {
        interval: 10 * 1000; running: true; repeat: true
        onTriggered: {
            battwatcher.lowBattery = UPower.onBattery &&
                                     (UPower.displayDevice.percentage <= battwatcher.warnLevel)
        }
    }

    AnimatedImage {
        id: gif
        anchors.centerIn: parent
        source: "file:///home/leich/Pictures/lowbat.gif"
        visible: true
        playing: true
        fillMode: Image.PreserveAspectFit
        cache: true
        width: 600
        height: 550
    }
}
