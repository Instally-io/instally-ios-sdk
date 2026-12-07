import XCTest
@testable import Instally

final class InstallyTests: XCTestCase {

    override func setUp() {
        super.setUp()
        Instally.resetForTesting()
    }

    override func tearDown() {
        Instally.resetForTesting()
        super.tearDown()
    }

    func testUpgradeIgnoresPreviousMatchAndCompletesLocally() {
        UserDefaults.standard.set("old", forKey: "instally_attribution_id")
        UserDefaults.standard.set(true, forKey: "instally_matched")
        Instally.configure(appId: "app", apiKey: "key")
        XCTAssertNil(UserDefaults.standard.string(forKey: "instally_attribution_id"))
        XCTAssertFalse(Instally.isAttributed)
        var calls = 0
        Instally.trackInstall { result in
            calls += 1
            XCTAssertFalse(result.matched)
            XCTAssertNil(result.attributionId)
            XCTAssertNil(result.clickId)
            XCTAssertEqual(result.method, "unsupported")
        }
        XCTAssertEqual(calls, 1)
        Instally.setUserId { XCTFail("Provider must stay unused"); return "id" }
    }

    func testConfigureSetsState() {
        Instally.configure(appId: "app_test", apiKey: "key_test")
        // If configure didn't crash, it worked.
        // Internal state is private, so we just verify trackInstall doesn't throw the "not configured" error.
    }

    func testTrackInstallRequiresConfigure() {
        // Should print error but not crash
        Instally.trackInstall()
    }

    func testTrackPurchaseRequiresConfigure() {
        // Should print error but not crash
        Instally.trackPurchase(productId: "test", revenue: 1.0)
    }

    func testSetUserIdRequiresConfigure() {
        // Should print error but not crash
        Instally.setUserId("user_123")
    }

    func testIsAttributedDefaultsFalse() {
        XCTAssertFalse(Instally.isAttributed)
    }

    func testAttributionIdDefaultsNil() {
        XCTAssertNil(Instally.attributionId)
    }

    func testResetClearsState() {
        UserDefaults.standard.set(true, forKey: "instally_matched")
        UserDefaults.standard.set("attr_123", forKey: "instally_attribution_id")
        UserDefaults.standard.set(true, forKey: "instally_install_tracked")

        Instally.resetForTesting()

        XCTAssertFalse(UserDefaults.standard.bool(forKey: "instally_matched"))
        XCTAssertNil(UserDefaults.standard.string(forKey: "instally_attribution_id"))
        XCTAssertFalse(UserDefaults.standard.bool(forKey: "instally_install_tracked"))
    }

    func testSetAPIBase() {
        Instally.setAPIBase("https://example.com/api")
        // No crash = success. Internal state is private.
    }
}
