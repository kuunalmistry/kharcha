
// Added by scripts/ios-fix.sh: hides the pale scroll-edge fade iOS 26 draws under the status bar.
class MainViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            webView?.scrollView.topEdgeEffect.isHidden = true
        }
        #endif
    }
}
