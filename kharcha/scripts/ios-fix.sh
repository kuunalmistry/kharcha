#!/usr/bin/env bash
# Removes the pale fade under the iOS status bar and makes the clock/battery white.
# Run from the project folder on your Mac, after `npx cap add ios`:   npm run ios:fix
set -e
APP=ios/App/App
[ -d "$APP" ] || { echo "ios/App/App not found. Run 'npx cap add ios' first."; exit 1; }

# 1) Add MainViewController to AppDelegate.swift (already part of the Xcode target)
if ! grep -q "class MainViewController" "$APP/AppDelegate.swift"; then
  cat ios-native/MainViewController.swift >> "$APP/AppDelegate.swift"
  echo "Added MainViewController to AppDelegate.swift"
fi

# 2) Use it as the app's view controller
SB="$APP/Base.lproj/Main.storyboard"
if grep -q 'customClass="CAPBridgeViewController"' "$SB"; then
  sed -i.bak 's/customClass="CAPBridgeViewController" customModule="Capacitor"/customClass="MainViewController" customModule="App"/' "$SB"
  rm -f "$SB.bak"
  echo "Storyboard now uses MainViewController"
fi

# 3) White clock and battery icons
PL="$APP/Info.plist"
/usr/libexec/PlistBuddy -c "Set :UIStatusBarStyle UIStatusBarStyleLightContent" "$PL" 2>/dev/null \
  || /usr/libexec/PlistBuddy -c "Add :UIStatusBarStyle string UIStatusBarStyleLightContent" "$PL"
echo "Status bar style set. Now run: npx cap sync ios, then Clean Build Folder in Xcode and run."
