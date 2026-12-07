#!/bin/zsh
# Build the web prototype and publish it to the fixed Vercel link.
set -e
cd "$(dirname "$0")/.."
export PATH="$HOME/development/flutter/bin:$PATH"

flutter build web --release
vercel deploy build/web --prod --yes --project powermatch-prototype --create-if-missing
