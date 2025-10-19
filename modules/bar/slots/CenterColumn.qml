import QtQuick
import QtQuick.Layouts

// Center area expands and centers its children horizontally.
Item {
  id: root
  default property alias content: inner.data
  implicitHeight: inner.implicitHeight

  // Fills remaining width from RowLayout in Bar.qml
  // and centers its content nicely.
  Item {
    id: innerWrap
    anchors.fill: parent

    RowLayout {
      id: inner
      anchors.verticalCenter: parent.verticalCenter
      anchors.horizontalCenter: parent.horizontalCenter
      spacing: 10
    }
  }
}
