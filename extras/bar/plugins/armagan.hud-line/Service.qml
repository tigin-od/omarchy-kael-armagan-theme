import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons

// Draws a click-through neon line along the bottom edge of the top bar while
// the kael-armagan theme is active. Hidden on every other theme.
Item {
  id: root
  property var shell: null

  property string kaelThemeName: ""
  readonly property bool kael: root.kaelThemeName === "kael-armagan"
  // Hidden together with the bar when the bar is toggled off (omarchy-toggle-bar).
  readonly property bool barHidden: !!root.shell && !!root.shell.bar && root.shell.bar.barHidden === true

  FileView {
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/current/theme.name"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.kaelThemeName = String(text() || "").trim()
    onLoadFailed: root.kaelThemeName = ""
  }

  Variants {
    model: Quickshell.screens
    PanelWindow {
      id: line
      required property var modelData
      screen: modelData
      visible: root.kael && !root.barHidden
      color: "transparent"
      WlrLayershell.namespace: "kael-hud-line"
      // Top layer, same as the bar: Hyprland fades top-layer surfaces under a
      // fullscreen window, so the line disappears together with the bar.
      // On the overlay layer it stayed visible above fullscreen windows.
      WlrLayershell.layer: WlrLayer.Top
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      exclusionMode: ExclusionMode.Ignore
      anchors { top: true; left: true; right: true }
      implicitHeight: Style.bar.sizeHorizontal + 1
      mask: Region {}

      // Soft glow just above the line.
      Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 1
        height: 3
        gradient: Gradient {
          orientation: Gradient.Vertical
          GradientStop { position: 0.0; color: "#00ff0033" }
          GradientStop { position: 1.0; color: "#55ff0033" }
        }
      }
      Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0.0; color: "#b026ff" }
          GradientStop { position: 0.35; color: "#ff0033" }
          GradientStop { position: 0.65; color: "#ff0033" }
          GradientStop { position: 1.0; color: "#00f0ff" }
        }
      }
      // Corner ticks, Breach Protocol style.
      Rectangle { x: 0; anchors.bottom: parent.bottom; width: 14; height: 3; color: "#b026ff" }
      Rectangle { anchors.right: parent.right; anchors.bottom: parent.bottom; width: 14; height: 3; color: "#00f0ff" }
    }
  }
}
