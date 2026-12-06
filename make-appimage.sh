#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(pacman -Q picard | awk '{print $2; exit}') # example command to get version of application here
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/org.musicbrainz.Picard.svg
export DESKTOP=/usr/share/applications/org.musicbrainz.Picard.desktop
export STARTUPWMCLASS=org.musicbrainz.Picard.desktop
export DEPLOY_PYTHON=1
export DEPLOY_GLIBC=1
export DEPLOY_QT=1
export USE_HOST_DRIVERS=1
# Deploy dependencies
quick-sharun \
  /usr/lib/libQt6Multimedia.so*  \
  /usr/bin/picard

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --test ./dist/*.AppImage
