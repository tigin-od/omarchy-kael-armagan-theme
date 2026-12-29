import QtQuick
import "KaelWeather.js" as KaelWeather

Image {
  id: icon
  property string glyph: ""
  readonly property real dpr: icon.Window.window ? icon.Window.window.devicePixelRatio : 1
  source: Qt.resolvedUrl(KaelWeather.source(".", icon.glyph))
  sourceSize.width: Math.ceil(width * dpr)
  sourceSize.height: Math.ceil(height * dpr)
  fillMode: Image.PreserveAspectFit
  smooth: true
}
