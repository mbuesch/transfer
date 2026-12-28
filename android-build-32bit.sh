#!/bin/sh
set -e

basedir="$(dirname "$(realpath "$0")")"
exec "$basedir/android-build.sh" armv7
