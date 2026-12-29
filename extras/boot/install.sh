#!/bin/bash
# Install or restore the kael-armagan boot, unlock and shutdown screens.
#
#   bash install.sh            install
#   bash install.sh --restore  put the original files back
#
# WARNING: this overwrites system files and rebuilds your boot images.
# Take a snapshot first:  omarchy snapshot create
set -euo pipefail

HERE=$(dirname "$(readlink -f "$0")")
BACKUP=/var/lib/kael-armagan-boot-backup

SPLASH=/usr/share/omarchy/default/splash/ui/Splash.qml
COVER=/usr/share/omarchy/shell/startup-cover.qml
GEN=/usr/bin/omarchy-theme-set-splash-icon
IMAGES=(
  /usr/share/plymouth/themes/omarchy/shutdown.png
  /usr/share/omarchy/default/plymouth/shutdown.png
  /var/lib/omarchy/login/shutdown.png
)

die() { echo "error: $*" >&2; exit 1; }

rebuild() {
  if [[ $(omarchy-boot-backend) == none ]]; then sudo mkinitcpio -P; else sudo "$(command -v omarchy-boot-rebuild)"; fi
}

expect() { # file sha256
  [[ -f $1 ]] || die "$1 not found. Nothing was changed."
  [[ $(sha256sum "$1" | cut -d' ' -f1) == "$2" ]] ||
    die "$1 is not the stock Omarchy 4.6.3 file these screens were made for. Nothing was changed."
}

case "${1:-}" in
  --restore)
    sudo test -d "$BACKUP" || die "no backup found in $BACKUP"
    # Leave alone any file an Omarchy update has replaced since.
    put_back() { # ours target
      if cmp -s "$1" "$2"; then sudo cp -af "$BACKUP$2" "$2"; else echo "skipped $2 (changed since install)"; fi
    }
    put_back "$HERE/Splash.qml" "$SPLASH"
    put_back "$HERE/startup-cover.qml" "$COVER"
    put_back "$HERE/omarchy-theme-set-splash-icon" "$GEN"
    for img in "${IMAGES[@]}"; do put_back "$HERE/shutdown.png" "$img"; done
    rebuild
    sudo rm -rf "$BACKUP"
    echo "Original boot screens restored."
    exit 0
    ;;
  "") ;;
  *) die "usage: bash install.sh [--restore]" ;;
esac

sudo test -d "$BACKUP" && die "already installed (backup exists in $BACKUP)"
expect "$SPLASH" f11d37eea0fecc36b53fc2ab4027c4f8af7bc993da154e7efc78256dafe21647
expect "$COVER" b935362ca881daab0d3447e0c71293ff0cd8b35c262db60eb14c77778454dd04
expect "$GEN" 744aa2c80611d6b3ee8157a778025a63776c86108c7d078beb6293449fe8aeba
for img in "${IMAGES[@]}"; do [[ -f $img ]] || die "$img not found. Nothing was changed."; done
[[ -f $HERE/shutdown.png ]] || die "shutdown.png is missing"

echo "This replaces system boot-screen files and rebuilds your boot images."
echo "Make sure you ran 'omarchy snapshot create' and know how to restore it."
read -r -p "Type 'yes' to continue: " answer
[[ $answer == yes ]] || die "cancelled"

sudo install -d -m 0755 "$BACKUP"
sudo cp -a --parents "$SPLASH" "$COVER" "$GEN" "${IMAGES[@]}" "$BACKUP/"

sudo install -m 0644 -o root -g root "$HERE/Splash.qml" "$SPLASH"
sudo install -m 0644 -o root -g root "$HERE/startup-cover.qml" "$COVER"
for img in "${IMAGES[@]}"; do sudo install -m 0644 -o root -g root "$HERE/shutdown.png" "$img"; done
sudo install -m 0755 -o root -g root "$HERE/omarchy-theme-set-splash-icon" "$GEN"

rebuild || die "boot image rebuild failed. Run: bash $0 --restore"
echo "Installed. Undo with: bash $0 --restore"
