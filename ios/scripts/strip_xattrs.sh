#!/bin/sh
# The repo lives under iCloud Documents, so Finder/file-provider metadata
# makes Xcode's CodeSign fail with "resource fork, Finder information, or
# similar detritus not allowed". Simulator signing is disabled in the Xcode
# project; this phase ad-hoc signs a clean copy so the simulator can install.
set +e
APP="${TARGET_BUILD_DIR}/${WRAPPER_NAME}"
[ -d "$APP" ] || exit 0

export COPYFILE_DISABLE=1

clean_tree() {
  target="$1"
  [ -e "$target" ] || return 0
  dot_clean -m "$target" >/dev/null 2>&1
  find "$target" \( -name '._*' -o -name '.DS_Store' \) -delete >/dev/null 2>&1
  xattr -cr "$target" >/dev/null 2>&1
  for attr in \
    com.apple.FinderInfo \
    com.apple.ResourceFork \
    com.apple.quarantine \
    com.apple.provenance \
    "com.apple.fileprovider.fpfs#P" \
    com.apple.macl
  do
    xattr -r -d "$attr" "$target" >/dev/null 2>&1
  done
}

tmp="$(mktemp -d "${TMPDIR:-/tmp}/nexgard-app.XXXXXX")"
ditto --norsrc "$APP" "$tmp/App.app"
clean_tree "$tmp/App.app"

if [ "${PLATFORM_NAME}" = "iphonesimulator" ]; then
  entitlements="${CODE_SIGN_ENTITLEMENTS:-}"
  case "$entitlements" in
    /*) ;;
    "") entitlements="" ;;
    *) entitlements="${SRCROOT}/${entitlements}" ;;
  esac
  if [ -n "$entitlements" ] && [ -f "$entitlements" ]; then
    /usr/bin/codesign --force --sign - --timestamp=none --entitlements "$entitlements" "$tmp/App.app" \
      || /usr/bin/codesign --force --sign - --timestamp=none "$tmp/App.app"
  else
    /usr/bin/codesign --force --sign - --timestamp=none "$tmp/App.app"
  fi
fi

rm -rf "$APP"
ditto --norsrc "$tmp/App.app" "$APP"
clean_tree "$APP"
# Keep this attribute. Clearing it lets iCloud stamp the bundle again.
xattr -w "com.apple.fileprovider.ignore#P" 1 "$APP" >/dev/null 2>&1
rm -rf "$tmp"
exit 0
