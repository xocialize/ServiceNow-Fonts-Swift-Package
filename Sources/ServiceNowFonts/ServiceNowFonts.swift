import Foundation
import SwiftUI
import OSLog

private let logger = Logger(subsystem: "com.mvsmarquee.ServiceNowFonts", category: "ServiceNowFonts")

public struct ServiceNowFont {
    /// Call this method in your app's initialization to register all ServiceNow fonts
    /// Example: In your App struct's init() or in a view's .onAppear
    public static func registerFonts() {
        ServiceNowFonts.allCases.forEach {
            registerFont(bundle: .module, fontName: $0.rawValue, fontExtension: "ttf")
        }
    }

    fileprivate static func registerFont(bundle: Bundle, fontName: String, fontExtension: String) {
        // Try both with and without the Resources/Fonts subdirectory
        guard let fontURL = bundle.url(forResource: fontName, withExtension: fontExtension, subdirectory: "Resources/Fonts") ??
                            bundle.url(forResource: fontName, withExtension: fontExtension),
              let fontDataProvider = CGDataProvider(url: fontURL as CFURL),
              let font = CGFont(fontDataProvider) else {
            logger.error("Could not load font '\(fontName, privacy: .public).\(fontExtension, privacy: .public)' — make sure font files are in Sources/ServiceNowFonts/Resources/Fonts/")
            return
        }

        var error: Unmanaged<CFError>?

        if !CTFontManagerRegisterGraphicsFont(font, &error) {
            if let error = error?.takeRetainedValue() {
                logger.error("Failed to register font '\(fontName, privacy: .public)': \(error.localizedDescription, privacy: .public)")
            } else {
                logger.error("Failed to register font '\(fontName, privacy: .public)'")
            }
        } else {
            logger.info("Registered font: \(fontName, privacy: .public)")
        }
    }
}
