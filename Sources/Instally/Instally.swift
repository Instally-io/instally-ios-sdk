import Foundation

/// Compatibility API for apps that share an Instally integration across platforms.
/// App Store installs do not provide an individual Instally click ID.
public final class Instally {
    public struct AttributionResult {
        public let matched: Bool
        public let attributionId: String?
        public let confidence: Double
        public let method: String
        public let clickId: String?
    }

    public static func configure(appId: String, apiKey: String) {
        clearLegacyState()
    }

    public static func setAPIBase(_ url: String) {}

    /// Completes locally, including when updating from a previous SDK version.
    public static func trackInstall(completion: ((AttributionResult) -> Void)? = nil) {
        completion?(AttributionResult(matched: false, attributionId: nil, confidence: 0,
                                      method: "unsupported", clickId: nil))
    }

    public static var isAttributed: Bool { false }
    public static var attributionId: String? { nil }
    public static func setUserId(_ userId: String) {}
    public static func setUserId(_ provider: @escaping () async throws -> String) {}
    public static func trackPurchase(productId: String, revenue: Double, currency: String = "USD",
                                     transactionId: String? = nil) {}

    private static func clearLegacyState() {
        for key in ["instally_install_tracked", "instally_attribution_id", "instally_matched"] {
            UserDefaults.standard.removeObject(forKey: key)
        }
    }

    public static func resetForTesting() { clearLegacyState() }

    @available(*, deprecated, renamed: "resetForTesting")
    public static func _resetForTesting() { resetForTesting() }
}
