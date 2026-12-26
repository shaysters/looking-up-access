#!/bin/sh
# Puts the finished mod (never the test tools) into a copy of the game or its demo. Give the folder as an argument; without one, the full game.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
G="${1:-/c/Program Files (x86)/Steam/steamapps/common/Looking Up I See Only A Ceiling}"; M="$G/LookingUpAccess"
[ -f "$G/luisoac.exe" ] || [ -f "$G/luisoac_demo.exe" ] || { echo "game not found: $G"; exit 1; }
if [ -f "$G/override.cfg" ] && ! grep -q LookingUpAccess "$G/override.cfg"; then echo "another override.cfg is there; left alone"; exit 1; fi
mkdir -p "$M" && cp "$ROOT"/mod/*.gd "$ROOT/native/out/lookingup_speech.dll" "$ROOT/lib/prism.dll" "$M/" && cp -r "$ROOT/lib/"*LICENSE* "$ROOT/lib/"*NOTICE* "$ROOT/lib/prism_licenses" "$M/" \
  && cp "$ROOT/mod/override.cfg" "$G/" && echo installed && ls "$M"
