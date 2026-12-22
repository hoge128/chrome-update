#!/bin/sh
# Usage: sudo sh linux/install.sh [policy-directory]
set -eu
src=$(cd "$(dirname "$0")" && pwd)/chrome-relaunch.json
dest=${1:-/etc/opt/chrome/policies/managed}
install -d -m 755 "$dest"
install -m 644 "$src" "$dest/chrome-relaunch.json"
echo "Installed / 設定しました: $dest/chrome-relaunch.json"
