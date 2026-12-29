#!/bin/bash
# Installs the KAEL terminal wordmark into ~/.local/bin, which comes before
# /usr/bin on Omarchy's PATH. No sudo, survives Omarchy updates.
# Use --remove to go back to the stock Omarchy logo and window title.
set -e
dir=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
if [[ ${1:-} == "--remove" ]]; then
  rm -f "$bin/omarchy-show-logo" "$bin/omarchy-launch-floating-terminal-with-presentation"
  echo "Removed. Omarchy's own logo and title are back."
  exit 0
fi
mkdir -p "$bin"
install -m 755 "$dir/omarchy-show-logo" "$bin/"
# Same launcher as Omarchy's, with the window title changed to Kael.
sed 's/--title=Omarchy/--title=Kael/' /usr/bin/omarchy-launch-floating-terminal-with-presentation > "$bin/omarchy-launch-floating-terminal-with-presentation"
chmod 755 "$bin/omarchy-launch-floating-terminal-with-presentation"
echo "Installed. Omarchy's install and update terminals now show KAEL."
