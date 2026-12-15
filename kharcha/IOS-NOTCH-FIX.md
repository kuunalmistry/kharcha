# Quick way (recommended)

```
npm install
npx cap add ios        # only the first time
npm run ios:fix        # adds the fix below and white status-bar icons
npx cap sync ios
```
Then in Xcode: Product > Clean Build Folder, and run. The app also asks the status-bar plugin for white icons on start.

---

# Manual steps (what the script does)

# Stop iOS from fading the top of the app

The pale fade under the clock is drawn by iOS 26 itself, not by the web page. Turn it off in the native project:

1. Create `ios/App/App/MainViewController.swift`:

```swift
import UIKit
import Capacitor

class MainViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        if #available(iOS 26.0, *) {
            webView?.scrollView.topEdgeEffect.isHidden = true
        }
    }
}
```

2. In `ios/App/App/Base.lproj/Main.storyboard`, select the View Controller and set its Class to `MainViewController` (Module: App).
3. Run `npx cap sync ios`, then rebuild from Xcode.

Fallback if step 1 does not compile in your Xcode: add `UIDesignRequiresCompatibility` = `YES` to `Info.plist`.

For white clock and battery icons on the red top: set `UIStatusBarStyle` to `UIStatusBarStyleLightContent` and `UIViewControllerBasedStatusBarAppearance` to `NO`.
