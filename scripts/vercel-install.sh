#!/bin/sh
# Runs on Vercel's servers: downloads Flutter (pinned version) for the web build.
set -e
FLUTTER_VERSION=3.50.2
curl -sSfL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" | tar -xJ -C /tmp
git config --global --add safe.directory /tmp/flutter
/tmp/flutter/bin/flutter config --no-analytics
/tmp/flutter/bin/flutter pub get
