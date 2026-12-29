import Quickshell
import Quickshell.Io
import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.weather"

  property string kaelThemeName: ""
  readonly property bool kael: root.kaelThemeName === "kael-armagan"
  FileView {
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/current/theme.name"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.kaelThemeName = String(text() || "").trim()
    onLoadFailed: root.kaelThemeName = ""
  }
  


  function injectPanel() {
    var target = panelLoader.item
    if (!target) return
    if ("bar" in target) target.bar = root.bar
    if ("settings" in target) target.settings = root.settings
    if ("anchorItem" in target) target.anchorItem = root.kael ? kaelButton : button
    
    if ("hostWidget" in target) target.hostWidget = root
  }

  function refresh() {
    if (panelLoader.item && panelLoader.item.refresh) panelLoader.item.refresh()
  }

  function togglePanel() {
    if (panelLoader.item && panelLoader.item.toggle) panelLoader.item.toggle()
  }

  // Shape contract for shell.summon/hide/toggle routing (Bar.findPanelWidget
  // requires open/close/opened on the bar-widget root). Open maps to the
  // panel's hotkey path so summoning suppresses the center hover reveal,
  // matching what the old per-plugin IpcHandler did.
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false

  function open() {
    if (panelLoader.item && panelLoader.item.openFromHotkey) panelLoader.item.openFromHotkey()
  }

  function close() {
    if (panelLoader.item && panelLoader.item.close) panelLoader.item.close()
  }

  // Forwarded so this widget can stand in for the panel as the bar's popout
  // identity: Bar.requestPopout prefers closeForPopoutSwitch over close, and
  // KeyboardPanel reads popoutSwitchClosing back off its owner.
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false

  function closeForPopoutSwitch() {
    if (panelLoader.item) panelLoader.item.closeForPopoutSwitch()
  }

  visible: panelLoader.item && panelLoader.item.label !== ""
  onKaelChanged: injectPanel()

  implicitWidth: root.kael ? kaelButton.implicitWidth : button.implicitWidth
  implicitHeight: root.kael ? kaelButton.implicitHeight : button.implicitHeight

  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: {
      root.injectPanel()
      Qt.callLater(root.injectPanel)
    }
  }

  BarIconButton {
    id: button
    visible: !root.kael && (hasVisualContent || keepSpace)
    anchors.fill: parent
    bar: root.bar
    text: panelLoader.item ? panelLoader.item.label : ""
    slotSize: Style.bar.statusSlot
    // Tooltip suppressed because the panel is the detail view.
    tooltipText: ""

    onPressed: function(b) {
      if (!root.bar) return
      if (b === Qt.RightButton) root.bar.run("omarchy-notification-send \"$(omarchy-weather-status)\"")
      else if (b === Qt.MiddleButton) root.refresh()
      else root.togglePanel()
    }
  }
  WidgetButton {
    id: kaelButton
    anchors.fill: parent
    bar: root.bar
    visible: root.kael
    interactive: root.kael
    text: ""
    labelVisible: false
    hasVisualContent: panelLoader.item ? panelLoader.item.label !== "" : false
    fixedWidth: root.vertical ? -1 : Math.ceil(wxRow.implicitWidth + Style.space(10))
    fixedHeight: root.vertical ? Math.ceil(wxBarIcon.height + Style.space(10)) : -1
    tooltipText: ""

    onPressed: function(b) {
      if (!root.bar) return
      if (b === Qt.RightButton) root.bar.run("omarchy-notification-send \"$(omarchy-weather-status)\"")
      else if (b === Qt.MiddleButton) root.refresh()
      else root.togglePanel()
    }

    Row {
      id: wxRow
      anchors.centerIn: parent
      spacing: Style.space(5)
      scale: kaelButton.pressScale
      LayoutMirroring.enabled: false

      Text {
        textFormat: Text.PlainText
        visible: !root.vertical
        anchors.verticalCenter: parent.verticalCenter
        text: "WX:"
        color: "#00f0ff"
        font.family: root.bar ? root.bar.fontFamily : Style.font.family
        font.pixelSize: Style.font.bodySmall
        font.bold: true
        font.letterSpacing: 1
        renderType: Text.NativeRendering
      }

      KaelWeatherIcon {
        id: wxBarIcon
        width: Math.min(Style.space(18), Math.max(12, kaelButton.height - 4))
        height: width
        anchors.verticalCenter: parent.verticalCenter
        glyph: panelLoader.item ? panelLoader.item.label : ""
      }

      Text {
        textFormat: Text.PlainText
        anchors.verticalCenter: parent.verticalCenter
        text: panelLoader.item && panelLoader.item.current && panelLoader.item.reportTempNum !== ""
          ? String(panelLoader.item.reportTempNum) + panelLoader.item.tempUnit
          : ""
        visible: !root.vertical && text !== ""
        color: "#c04cff"
        font.family: root.bar ? root.bar.fontFamily : Style.font.family
        font.pixelSize: Style.font.bodySmall
        font.bold: true
        renderType: Text.NativeRendering
      }

    }
  }
}
