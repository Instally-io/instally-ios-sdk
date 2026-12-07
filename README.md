# Instally for iOS

Instally links count clicks and send iOS visitors to the App Store. Neither action requires an SDK in your app. The App Store does not pass an Instally click ID to the installed app.

This source candidate preserves the Swift API for apps migrating from older versions. It makes no network requests. `trackInstall` completes locally with `matched == false`, a nil ID, and method `unsupported`. Purchase and user ID calls have no effect. Configuration removes the previous SDK’s cached match. Earlier versions used different collection behavior.

## Test the candidate

Requires Swift 5.9 or later. In Xcode, choose **File → Add Package Dependencies → Add Local** and select this reviewed checkout. Add the **Instally** product to the app target. The package supports iOS 14 and later. The candidate has no public release tag yet.

Run `swift test` from this directory. Build the native iOS sample against the same checkout and confirm that the app contains the Instally resource bundle with its PrivacyInfo.xcprivacy manifest.

## Release verification

After release review, verify that the public tag points to the reviewed commit with `git ls-remote --tags https://github.com/Instally-io/instally-ios-sdk.git`. Resolve that exact version from a fresh SwiftPM consumer, build it for an iOS simulator, and verify the bundled manifest before advertising a version.

[Privacy policy](https://instally.io/privacy) · [MIT license](LICENSE)
