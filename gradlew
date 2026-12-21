#!/usr/bin/env sh
set -eu

APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GRADLE_VERSION="8.9"
DIST_ZIP="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/gradle-${GRADLE_VERSION}-bin"

mkdir -p "$CACHE_DIR"
ZIP_FILE="$CACHE_DIR/gradle-${GRADLE_VERSION}-bin.zip"
GRADLE_DIR="$CACHE_DIR/gradle-${GRADLE_VERSION}"

if [ ! -x "$GRADLE_DIR/bin/gradle" ]; then
  curl -fsSL "$DIST_ZIP" -o "$ZIP_FILE"
  unzip -qo "$ZIP_FILE" -d "$CACHE_DIR"
fi

exec "$GRADLE_DIR/bin/gradle" "$@"
