#!/usr/bin/env bash
set -euo pipefail
APK_SRC="${1:-FILL_PATH_TO_DECOMPILED_APK}"
OUT="$(cd "$(dirname "$0")/.." && pwd)"
if [ ! -d "$APK_SRC" ]; then echo "apk root missing: $APK_SRC" >&2; exit 1; fi

mkdir -p "$OUT/Sources/App/Generated" "$OUT/Resources"

MANIFEST="$APK_SRC/AndroidManifest.xml"
if [ -f "$MANIFEST" ]; then
  grep -oE 'activity[^>]*android:name="[^"]+"' "$MANIFEST" \
    | sed -E 's/.*android:name="([^"]+)".*/\1/' \
    | while read -r full; do
        cls="${full##*.}"
        file="$OUT/Sources/App/Generated/${cls}.swift"
        [ -f "$file" ] && continue
        cat > "$file" <<SWIFT
// Auto-generated from AndroidManifest: $full
import UIKit

final class ${cls}: Activity {
    override func onCreate(_ savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        view.backgroundColor = .systemBackground
        title = "${cls}"
        // TODO: port logic from ${full}
    }
}
SWIFT
      done
fi

STRINGS_XML="$APK_SRC/res/values/strings.xml"
if [ -f "$STRINGS_XML" ]; then
  python3 - "$STRINGS_XML" "$OUT/Resources/android_strings.plist" <<'PY'
import plistlib, re, sys
src, dst = sys.argv[1], sys.argv[2]
with open(src, encoding="utf-8") as f: xml = f.read()
pairs = re.findall(r'<string name="([^"]+)"[^>]*>(.*?)</string>', xml, re.S)
out = {k: re.sub(r'\\(.)', r'\1', v).strip() for k, v in pairs}
with open(dst, "wb") as f: plistlib.dump(out, f)
print(f"wrote {len(out)} strings → {dst}")
PY
fi

if [ -f "$MANIFEST" ]; then
  grep -oE 'uses-permission[^>]*android:name="[^"]+"' "$MANIFEST" \
    | sed -E 's/.*android:name="android.permission.([^"]+)".*/\1/' \
    | sort -u > "$OUT/Sources/App/Generated/permissions.txt"
  echo "permissions → Sources/App/Generated/permissions.txt"
fi

if [ -d "$APK_SRC/lib" ]; then
  find "$APK_SRC/lib" -name '*.so' -printf '%f\n' | sort -u > "$OUT/Sources/App/Generated/native_libs.txt" || true
fi

echo "done."
