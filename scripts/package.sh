#!/bin/sh
# Builds the release zip: dist/LookingUpAccess.zip. Extracting it into the game's folder installs the mod.
# The speech bridge must be built first (native/build.bat).
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; S="$ROOT/dist/stage"; M="$S/LookingUpAccess"; OUT="$ROOT/dist/LookingUpAccess.zip"
rm -rf "$S" "$OUT"; mkdir -p "$M/licenses/Prism"
cp "$ROOT"/mod/*.gd "$ROOT/native/out/lookingup_speech.dll" "$ROOT/lib/prism.dll" "$ROOT/README.md" "$ROOT/CHANGELOG.md" "$M/"
cp "$ROOT/mod/override.cfg" "$S/"
cp -r "$ROOT/lib/LICENSE" "$ROOT/lib/NOTICE" "$ROOT/lib/prism_licenses" "$M/licenses/Prism/"
cp "$ROOT/lib/godot-headers-LICENSE.md" "$M/licenses/"
python -I -c "
import os, sys, zipfile
stage, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for d, _, files in sorted(os.walk(stage)):
        for f in sorted(files):
            p = os.path.join(d, f)
            z.write(p, os.path.relpath(p, stage).replace(os.sep, '/'))
" "$(cygpath -w "$S")" "$(cygpath -w "$OUT")"
rm -rf "$S"
echo "$OUT"
