.pragma library

var icons = {
  "e30d": "sun",
  "e32b": "moon",
  "e302": "partly-day",
  "e32e": "partly-night",
  "e33d": "cloud",
  "e313": "fog",
  "e346": "fog-night",
  "e308": "showers",
  "e333": "showers-night",
  "e30a": "snow-showers",
  "e327": "snow-showers-night",
  "e3ad": "sleet",
  "e31d": "storm",
  "e318": "rain",
  "e31a": "snow"
}

function source(base, glyph) {
  var value = String(glyph || "")
  var key = value.length ? value.charCodeAt(0).toString(16) : ""
  return base + "/kael-icons/" + (icons[key] || "cloud") + ".svg"
}
