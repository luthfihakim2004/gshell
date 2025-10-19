import QtQuick

Text {
  id: time
  color: "#ffffff"
  font.pixelSize: 14
  font.family: "Mononoki Nerd Font"
  text: currentTime

  property string currentTime: ""

  function updateNow() {
    const now = new Date()
    currentTime = Qt.formatDate(now, "MMM dd") + "  " + Qt.formatTime(now, "hh:mm")
  }

  Component.onCompleted: updateNow()
  Timer {
    interval: 60 * 1000; running: true; repeat: true
    onTriggered: time.updateNow()
  }
}
