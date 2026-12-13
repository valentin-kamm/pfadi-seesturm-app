#!/bin/sh
# Exports the shared Swift package so the Android app can use it.
# Usage:
#   ./update-android.sh          debug build, for daily development
#   ./update-android.sh release  release build, for the Play Store

set -e
cd "$(dirname "$0")"

if [ "$1" = "release" ]; then
    skip export --project seesturm-model -d Android/lib/release/ --release
else
    skip export --project seesturm-model -d Android/lib/debug/ --debug
fi