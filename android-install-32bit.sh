#!/bin/sh
set -e

basedir="$(dirname "$(realpath "$0")")"
APK_SIGNED="${APK_SIGNED:-transfer-armv7.apk}" exec "$basedir/android-install.sh"
