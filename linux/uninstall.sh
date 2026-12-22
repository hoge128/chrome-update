#!/bin/sh
# Usage: sudo sh linux/uninstall.sh [policy-directory]
set -eu
dest=${1:-/etc/opt/chrome/policies/managed}
rm -f "$dest/chrome-relaunch.json"
echo "Removed / 取り消しました: $dest/chrome-relaunch.json"
