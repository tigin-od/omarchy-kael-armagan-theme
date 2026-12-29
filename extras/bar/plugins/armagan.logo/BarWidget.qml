import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

// Based on Omarchy's menu launcher (omarchy.menu/BarWidget.qml).
// Only the bar button is replaced; the built-in Omarchy menu stays in charge.
BarWidget {
  id: root
  moduleName: "armagan.logo"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  property string kaelThemeName: ""
  readonly property bool kael: root.kaelThemeName === "kael-armagan"
  readonly property bool useCustomLogo: root.kael && customLogo.status === Image.Ready

  FileView {
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/current/theme.name"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.kaelThemeName = String(text() || "").trim()
    onLoadFailed: root.kaelThemeName = ""
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.useCustomLogo ? "" : "\ue900"
    fontFamily: "omarchy"
    hasVisualContent: true
    onPressed: function(button) {
      if (!root.bar) return
      if (button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
      else if (!root.bar.shell || typeof root.bar.shell.toggle !== "function" || !root.bar.shell.toggle("omarchy.menu", JSON.stringify({ menu: "root" })))
        root.bar.run("omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'")
    }

    Image {
      id: customLogo
      readonly property real dpr: root.Window.window ? root.Window.window.devicePixelRatio : 1
      width: Math.min(Style.space(20), Math.max(12, button.height - 4))
      height: width
      x: {
        root.x; root.parent ? root.parent.x : 0
        var local = (button.width - width) / 2
        var global = button.mapToItem(null, local, 0).x
        return local + (Math.round(global * dpr) / dpr - global)
      }
      y: {
        root.y
        var local = (button.height - height) / 2
        var global = button.mapToItem(null, 0, local).y
        return local + (Math.round(global * dpr) / dpr - global)
      }
      z: 2
      visible: root.useCustomLogo
      source: Qt.resolvedUrl("kael-armagan-logo.svg")
      sourceSize.width: Math.round(width * dpr)
      sourceSize.height: Math.round(height * dpr)
      fillMode: Image.PreserveAspectFit
      scale: button.pressScale
    }
  }
}
