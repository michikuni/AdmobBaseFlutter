#!/bin/sh
set -eu

TEST_ADMOB_APP_ID="ca-app-pub-3940256099942544~1458002511"
PLIST="${TARGET_BUILD_DIR}/${INFOPLIST_PATH}"

# Decode APP_ENV from Flutter's comma-separated base64 DART_DEFINES
APP_ENV=""
if [ -n "${DART_DEFINES:-}" ]; then
  OLD_IFS="$IFS"
  IFS=","
  for item in $DART_DEFINES; do
    decoded=$(printf '%s' "$item" | base64 --decode 2>/dev/null || printf '%s' "$item" | base64 -D 2>/dev/null || true)
    case "$decoded" in
      APP_ENV=*)
        APP_ENV=$(printf '%s' "${decoded#APP_ENV=}" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
        ;;
    esac
  done
  IFS="$OLD_IFS"
fi

# Debug, Profile, or explicit APP_ENV=dev -> always use Google iOS Test AdMob App ID
if [ "${CONFIGURATION:-}" = "Debug" ] || [ "${CONFIGURATION:-}" = "Profile" ] || [ "$APP_ENV" = "dev" ]; then
  if [ -f "$PLIST" ]; then
    /usr/libexec/PlistBuddy -c "Set :GADApplicationIdentifier ${TEST_ADMOB_APP_ID}" "$PLIST"
  fi
  echo "AdmobBase iOS: using TEST AdMob App ID (CONFIGURATION=${CONFIGURATION:-unknown}, APP_ENV=${APP_ENV:-default})"
  exit 0
fi

# Release prod build -> require real ADMOB_APP_ID in ios/Flutter/Release.xcconfig
if [ -z "${ADMOB_APP_ID:-}" ] || printf '%s' "${ADMOB_APP_ID}" | grep -q "REPLACE_ME"; then
  echo "error: Thieu AdMob App ID that cho iOS (ADMOB_APP_ID = ${ADMOB_APP_ID:-empty}). Dien vao ios/Flutter/Release.xcconfig, hoac truyen --dart-define=APP_ENV=dev de build ban QA dung ID test."
  exit 1
fi
