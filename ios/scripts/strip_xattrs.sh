#!/bin/sh
# Drop iCloud/Finder xattrs from the app bundle so Xcode's CodeSign
# does not fail with "resource fork, Finder information, or similar detritus not allowed".
set -e
APP="${TARGET_BUILD_DIR}/${WRAPPER_NAME}"
[ -d "$APP" ] || exit 0

xattr -cr "$APP" >/dev/null 2>&1 || true
xattr -w com.apple.fileprovider.ignore#P 1 "$APP" >/dev/null 2>&1 || true

find "$APP" \( -type f -o -type d \) -print0 2>/dev/null | while IFS= read -r -d '' path; do
  xattr -c "$path" >/dev/null 2>&1 || true
done

find "$APP" -type f \( -name 'Flutter' -o -name '*.dylib' -o -perm +111 \) -print0 2>/dev/null | while IFS= read -r -d '' binary; do
  case "$binary" in
    *.png|*.jpg|*.json|*.plist|*.nib|*.car|*.strings) continue ;;
  esac
  tmp="$(mktemp)"
  cat "$binary" > "$tmp"
  cat "$tmp" > "$binary"
  rm -f "$tmp"
  xattr -c "$binary" >/dev/null 2>&1 || true
done

exit 0
