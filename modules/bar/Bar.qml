import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

import "./slots"
import "./components"

PanelWindow {
  id: panel
  color: "transparent"

  WlrLayershell.layer: WlrLayershell.Top
  implicitHeight: 40
  WlrLayershell.exclusiveZone: implicitHeight

  anchors { top: true; left: true; right: true }
  margins { top: 10; left: 10; right: 10; }

  // Background (optional)
  Rectangle {
    anchors.fill: parent
    color: "#101015"
    radius: 10
  }

  // 3 logical areas: left | center | right
  RowLayout {
    id: rail
    anchors.fill: parent
    anchors.margins: 10
    spacing: 16

    // === LEFT ===
    LeftColumn {
      Layout.alignment: Qt.AlignVCenter
      // Example: Workspaces widget
      Workspaces { }
    }

    // === CENTER (auto expands) ===
    CenterColumn {
      Layout.fillWidth: true
      Layout.alignment: Qt.AlignVCenter
      // Example: Time widget
      Time { }
    }

    // === RIGHT ===
    RightColumn {
      Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
      //spacing: 12
      // Example: Battery icon widget
      Battery { }
    }
  }
}
