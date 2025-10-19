import QtQuick
import Quickshell.Services.UPower

Row {
  id: root
  spacing: 6

  property real pct: UPower.displayDevice.percentage
  property bool onBat: UPower.onBattery

  // Simple icon: you can swap to SVG or Nerd Font glyphs
  Text {
    text: root.onBat ? "" : ""   // or any glyphs you prefer
    color: "#ffffff"
    font.pixelSize: 14
  }
  Text {
    text: Math.round(root.pct) + "%"
    color: "#ffffff"
    font.pixelSize: 14
  }

  Connections {
    target: UPower.displayDevice
    function onPercentageChanged() { root.pct = UPower.displayDevice.percentage }
  }
  Connections {
    target: UPower
    function onOnBatteryChanged() { root.onBat = UPower.onBattery }
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    onClicked: {
      // TODO: open a power menu or details popup
    }
  }
}
