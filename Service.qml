import QtQuick
import Quickshell
import Quickshell.Io

// One Ultron control for the bar and for Super+U. The HUD itself stays
// the existing user service; this only starts it and focuses the window.
Item {
  id: root

  property bool online: false
  property bool opening: false

  function scriptFile() {
    var text = Qt.resolvedUrl("ultron-toggle").toString()
    if (text.indexOf("file://") === 0) text = text.substring(7)
    return decodeURIComponent(text)
  }

  function toggle() {
    if (launcher.running) return
    launcher.command = [root.scriptFile()]
    root.opening = true
    launcher.running = true
  }

  function refresh() {
    if (!probe.running) probe.running = true
  }

  Process {
    id: launcher
    command: ["true"]

    onExited: function(exitCode) {
      root.opening = false
      root.refresh()
      if (exitCode !== 0) console.warn("Ultron toggle exited " + exitCode)
    }
  }

  Process {
    id: probe
    command: ["/usr/bin/systemctl", "--user", "is-active", "--quiet", "ultron.service"]

    onExited: function(exitCode) {
      root.online = exitCode === 0
    }
  }

  Timer {
    interval: 2000
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }

  IpcHandler {
    target: "io.github.htbzthtdht-byte.ultron"

    function toggle(): string {
      root.toggle()
      return "opening"
    }

    function status(): string {
      return root.online ? "online" : "offline"
    }
  }
}
