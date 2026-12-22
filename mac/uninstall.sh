#!/bin/sh
# Removes only the profile installed from this repository. Run with sudo.
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "Run with sudo / sudo を付けて実行してください: sudo sh $0" >&2
  exit 1
fi
profiles remove -type configuration -identifier local.chrome-update.relaunch
