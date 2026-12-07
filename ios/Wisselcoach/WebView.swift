import SwiftUI
import WebKit

/// Toont de meegeleverde index.html. Dat is hetzelfde bestand als de webversie in de hoofdmap van de repo.
struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default() // bewaart de wedstrijd en instellingen tussen sessies
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.bounces = false
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 0.357, green: 0.176, blue: 0.569, alpha: 1)

        if let fileURL = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: fileURL, encoding: .utf8) {
            // Vast webadres als basis, zodat de opslag en de online geschiedenis net zo werken als in Safari.
            webView.loadHTMLString(html, baseURL: URL(string: "https://jtenkate-sudo.github.io/Wissel-Chris/"))
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
