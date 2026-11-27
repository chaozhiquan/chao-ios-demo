#!/bin/bash
set -euo pipefail
SDK_PATH=$(xcrun --sdk iphoneos --show-sdk-path)
swift build -c release --sdk "$SDK_PATH" --triple arm64-apple-ios16.0
BIN_DIR=$(swift build -c release --sdk "$SDK_PATH" --triple arm64-apple-ios16.0 --show-bin-path)
rm -rf Payload ChaoDemo.app ChaoDemo.ipa
mkdir -p ChaoDemo.app
cp "$BIN_DIR/ChaoDemo" ChaoDemo.app/
cp Info.plist ChaoDemo.app/
printf 'APPL????' > ChaoDemo.app/PkgInfo
mkdir -p Payload
cp -R ChaoDemo.app Payload/
zip -qry ChaoDemo.ipa Payload
ls -la ChaoDemo.ipa
