#!/bin/sh
set -e

basedir="$(dirname "$(realpath "$0")")"
cd "$basedir"

if [ -z "$APK_SIGNED" ]; then APK_SIGNED="transfer-armv7.apk"; fi

adb uninstall ch.bues.Transfer 2>/dev/null || true
adb install "$APK_SIGNED"
