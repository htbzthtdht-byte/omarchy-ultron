import QtQuick
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.htbzthtdht-byte.ultron"

  property QtObject engine: null

  readonly property bool online: engine && engine.online === true
  readonly property bool opening: engine && engine.opening === true

  function refreshEngine() {
    var api = root.bar && root.bar.shell
    var next = api && api.serviceFor ? api.serviceFor(root.moduleName) : null
    if (next !== root.engine) root.engine = next
  }

  function toggleScript() {
    var text = Qt.resolvedUrl("ultron-toggle").toString()
    if (text.indexOf("file://") === 0) text = text.substring(7)
    return decodeURIComponent(text)
  }

  function toggle() {
    root.refreshEngine()
    if (root.engine && root.engine.toggle) {
      root.engine.toggle()
      return
    }
    if (root.bar) root.bar.run(root.toggleScript())
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onBarChanged: root.refreshEngine()
  Component.onCompleted: root.refreshEngine()

  Timer {
    interval: 1000
    repeat: true
    running: root.engine === null
    onTriggered: root.refreshEngine()
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.vertical ? "U" : "Ultron"
    active: root.online || root.opening
    tooltipText: root.online
      ? "Ultron is online. Click opens the HUD. Super+U does the same."
      : "Start Ultron and open the HUD. Super+U does the same."

    onPressed: function(buttonCode) {
      root.toggle()
    }
  }
}
