#!/usr/bin/env sh
# Lightweight Gradle bootstrapper. Downloads Gradle 8.9 on first run.
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
VERSION=8.9
GRADLE_USER_HOME=${GRADLE_USER_HOME:-"$HOME/.gradle"}
DIST_DIR="$GRADLE_USER_HOME/wrapper/dists/gradle-$VERSION-bin/manual"
GRADLE="$DIST_DIR/gradle-$VERSION/bin/gradle"
if [ ! -x "$GRADLE" ]; then
  mkdir -p "$DIST_DIR"
  ZIP="$DIST_DIR/gradle-$VERSION-bin.zip"
  URL="https://services.gradle.org/distributions/gradle-$VERSION-bin.zip"
  echo "Downloading Gradle $VERSION (first build only)..."
  if command -v curl >/dev/null 2>&1; then
    curl -fL "$URL" -o "$ZIP"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$ZIP" "$URL"
  else
    echo "Please install curl or wget to download Gradle." >&2
    exit 1
  fi
  if command -v unzip >/dev/null 2>&1; then
    unzip -q "$ZIP" -d "$DIST_DIR"
  else
    echo "Please install unzip to extract Gradle." >&2
    exit 1
  fi
  rm -f "$ZIP"
fi
exec "$GRADLE" -p "$APP_HOME" "$@"
