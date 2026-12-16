import UIKit
import Capacitor

/// Capacitor's web view, kept clear of the window controls on iPad.
class GameViewController: CAPBridgeViewController {
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        clearWindowControls()
    }

    /// In a window on iPad (iPadOS 26 and later), the close, minimise and resize
    /// buttons sit over the app's top-left corner, where the web page has its ☰ menu
    /// and back buttons. The page keeps its content below the top of the safe area
    /// (env(safe-area-inset-top)), so the safe area is made to start below the
    /// buttons. Nothing changes where there are none (on iPhone, for example).
    private func clearWindowControls() {
        guard #available(iOS 26.0, *) else { return }
        let current = additionalSafeAreaInsets.top
        let base = view.safeAreaInsets.top - current // the system's own safe area
        let clear = view.edgeInsets(for: .safeArea(cornerAdaptation: .vertical)).top
        let extra = max(0, clear - base)
        if extra != current {
            additionalSafeAreaInsets.top = extra
        }
    }
}
