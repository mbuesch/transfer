#!/bin/sh

basedir="$(dirname "$(realpath "$0")")"
cd "$basedir"

cargo clean
rm -f transfer-aarch64-release.aab
rm -f transfer-aarch64-release.apk
rm -f transfer-aarch64-release.apk.idsig
rm -f transfer-aarch64-unsigned.aab
rm -f transfer-aarch64-unsigned.apk
rm -f transfer-aarch64.aab
rm -f transfer-aarch64.apk
rm -f transfer-aarch64.apk.idsig
rm -f transfer-armv7-release.aab
rm -f transfer-armv7-release.apk
rm -f transfer-armv7-release.apk.idsig
rm -f transfer-armv7-unsigned.aab
rm -f transfer-armv7-unsigned.apk
rm -f transfer-armv7.aab
rm -f transfer-armv7.apk
rm -f transfer-armv7.apk.idsig
rm -f transfer-desktop-linux-x64
rm -f transfer-desktop-windows-x64.exe
