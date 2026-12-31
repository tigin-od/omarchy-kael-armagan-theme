import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

// Terminal-style tag such as "KAEL//ARMAGAN" or "NET:". Only drawn while the
// kael-armagan theme is active; collapses to nothing on every other theme.
BarWidget {
  id: root
  moduleName: "armagan.hud-label"

  property string kaelThemeName: ""
  readonly property bool kael: root.kaelThemeName === "kael-armagan"
  readonly property string label: String(setting("label", "SYS://ONLINE"))
  readonly property color labelColor: String(setting("color", "#00f0ff"))
  readonly property bool boxed: setting("boxed", false) === true
  // Current account name, uppercased; never a hardcoded personal name.
  readonly property string userName: String(Quickshell.env("USER") || Quickshell.env("LOGNAME") || "user").toUpperCase()

  FileView {
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/current/theme.name"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.kaelThemeName = String(text() || "").trim()
    onLoadFailed: root.kaelThemeName = ""
  }

  visible: root.kael
  implicitWidth: root.kael ? frame.width + Style.space(6) : 0
  implicitHeight: root.bar ? root.bar.barSize : Style.bar.sizeHorizontal

  Rectangle {
    id: frame
    anchors.centerIn: parent
    width: labelText.implicitWidth + (root.boxed ? Style.space(12) : Style.space(4))
    height: labelText.implicitHeight + Style.space(4)
    color: root.boxed ? Qt.rgba(root.labelColor.r, root.labelColor.g, root.labelColor.b, 0.08) : "transparent"
    border.width: root.boxed ? 1 : 0
    border.color: Qt.rgba(root.labelColor.r, root.labelColor.g, root.labelColor.b, 0.7)
    radius: 0

    Text {
      id: labelText
      textFormat: Text.PlainText
      anchors.centerIn: parent
      text: root.label === "@USER" ? root.userName : root.label
      color: root.labelColor
      font.family: root.bar ? root.bar.fontFamily : Style.font.family
      font.pixelSize: Style.font.bodySmall
      font.bold: true
      font.letterSpacing: 1
      renderType: Text.NativeRendering
    }
  }
}
