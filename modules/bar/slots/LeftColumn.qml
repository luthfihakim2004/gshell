import QtQuick
import QtQuick.Layouts

Item {
  id: root
  default property alias content: box.data
  implicitHeight: box.implicitHeight
  implicitWidth: box.implicitWidth

  RowLayout {
    id: box
    anchors.fill: parent
    spacing: 10
  }
}
