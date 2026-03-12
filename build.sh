#!/bin/bash
set -e

echo "🐶 Building DeskPup..."

cd "$(dirname "$0")"

# Build release binary
swift build -c release 2>&1

# Create .app bundle
APP_DIR="DeskPup.app/Contents/MacOS"
mkdir -p "$APP_DIR"
cp .build/release/DeskPup "$APP_DIR/DeskPup"

# Info.plist
cat > "DeskPup.app/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>DeskPup</string>
    <key>CFBundleIdentifier</key>
    <string>com.deskpup.app</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleExecutable</key>
    <string>DeskPup</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSUIElement</key>
    <true/>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
</plist>
PLIST

echo ""
echo "✅ Build complete!"
echo ""
echo "To run:  open DeskPup.app"
echo "   or:   ./DeskPup.app/Contents/MacOS/DeskPup"
