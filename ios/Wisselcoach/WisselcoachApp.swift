import SwiftUI

@main
struct WisselcoachApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .ignoresSafeArea()
                .onAppear {
                    // Scherm aan houden tijdens de wedstrijd (de Wake Lock API werkt niet in een ingebouwde webweergave).
                    UIApplication.shared.isIdleTimerDisabled = true
                }
        }
    }
}
