#!/bin/bash
# Kael icon set generator: redraws Omarchy's Papercraft app icons as
# Cyberpunk 2077 terminal tiles (cut-corner frame, scanlines, bracket corners,
# chromatic cyan/red offset, neon cyan line glyph, hex tag).
# Usage: bash make-kael-icons.sh [source-dir] [out-set-dir]
# Defaults: Omarchy's Papercraft set -> ~/.config/omarchy/icons/kael
# Requires: rsvg-convert (librsvg) and magick (ImageMagick 7).
set -euo pipefail
SRC=${1:-"${OMARCHY_PATH:-/usr/share/omarchy}/icons/papercraft"}
OUT=${2:-"$HOME/.config/omarchy/icons/kael"}
HERE=$(dirname "$(readlink -f "$0")")
THEME_DIR=$(readlink -f "$HERE/../..")

for cmd in rsvg-convert magick; do
  command -v "$cmd" >/dev/null || { echo "Missing $cmd (install librsvg and imagemagick)" >&2; exit 1; }
done
[[ -d $SRC ]] || { echo "No such directory: $SRC" >&2; exit 1; }
[[ $(readlink -f "$SRC") != "$(readlink -f "$OUT")" ]] || { echo "Source and output must differ" >&2; exit 1; }

W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
mkdir -p "$W/src" "$OUT"
shopt -s nullglob
for f in "$SRC"/*.svg; do cp "$f" "$W/src/"; done
tpls=("$SRC"/*.svg.tpl)
if (( ${#tpls[@]} )); then
  mkdir "$W/tpl"
  cp "${tpls[@]}" "$W/tpl/"
  omarchy-theme-set-templates --icons "$THEME_DIR" "$W/src" "$W/tpl"
fi
shopt -u nullglob
compgen -G "$W/src/*.svg" >/dev/null || { echo "No SVG icons in $SRC" >&2; exit 1; }

FONT=${KAEL_FONT:-/usr/share/fonts/TTF/MapleMono-NF-CN-Bold.ttf}
if [[ ! -f $FONT ]]; then
  FONT=$(fc-match -f '%{file}' 'monospace:bold')
fi

rsvg-convert -w 512 -h 512 "$HERE/tile.svg" -o "$W/tile.png"

count=0
for svg in "$W/src"/*.svg; do
  count=$((count + 1))
  printf '\r%d icons' "$count"
  name=$(basename "$svg" .svg)
  tag=$(printf '%s' "$name" | cksum | awk '{printf "0x%02X", $1 % 256}')
  rsvg-convert -w 512 -h 512 "$svg" -o "$W/src.png"
  magick "$W/src.png" -alpha off -colorspace gray -morphology Edge Diamond:1 -threshold 8% -morphology Dilate Disk:2.2 "$W/e.png"
  magick "$W/e.png" -trim +repage -resize '290x290>' "$W/glyph.png"
  [ -s "$W/glyph.png" ] || cp "$W/e.png" "$W/glyph.png"
  magick "$W/glyph.png" -alpha copy -fill '#ff0033' -colorize 100 "$W/red.png"
  magick "$W/glyph.png" -alpha copy -fill '#00f0ff' -colorize 100 "$W/cyan.png"
  magick "$W/cyan.png" -channel A -evaluate multiply 0.55 +channel -blur 0x9 "$W/glow.png"
  magick "$W/tile.png" \
    "$W/red.png"  -gravity center -geometry -6-2 -compose over -composite \
    "$W/cyan.png" -gravity center -geometry +6+2 -composite \
    "$W/glow.png" -gravity center -composite \
    "$W/cyan.png" -gravity center -composite \
    -font "$FONT" -pointsize 26 -fill '#00f0ff' -gravity southwest -annotate +44-30 "$tag" \
    -strip -depth 8 -define png:compression-level=9 "$W/out.png"
  b64=$(base64 -w0 "$W/out.png")
  printf '<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="512" height="512" viewBox="0 0 512 512"><title>%s</title><image width="512" height="512" xlink:href="data:image/png;base64,%s"/></svg>\n' "$name" "$b64" > "$OUT/$name.svg"
done
printf '\nDone: %d icon(s) in %s\n' "$count" "$OUT"
