#!/bin/sh
# Opens the profile and the Device Management screen. macOS requires the user to approve the install there.
set -eu
dir=$(cd "$(dirname "$0")" && pwd)
open "$dir/chrome-relaunch.mobileconfig"
sleep 2
open "x-apple.systempreferences:com.apple.Profiles-Settings.extension"
echo "Double-click the profile in Device Management to install it."
echo "デバイス管理の画面でプロファイルをダブルクリックし、インストールしてください。"
