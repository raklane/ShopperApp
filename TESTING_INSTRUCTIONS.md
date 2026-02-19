# iOS Shopper App - Test Instructions

## Prerequisites
- macOS with Xcode installed (Xcode 15+ recommended).
- iOS Simulator installed via Xcode.
- Swift (bundled with Xcode).

## Project Setup (One Time)
1. Open Xcode and create a new **iOS App** project.
   - Product Name: `ShopperApp`
   - Interface: `SwiftUI`
   - Language: `Swift`
2. In the new project, add the files from this repo:
   - Add all files under `ShopperApp/` to the **ShopperApp** app target.
   - Add all files under `ShopperAppUITests/` to the **ShopperAppUITests** test target.
3. Ensure **ShopperApp** is set as the main app target and builds without errors.

## Run the App
1. Select an iOS Simulator (e.g., iPhone 15).
2. Click **Run** in Xcode.
3. Use any username and a password with at least 4 characters to log in.

## Run UI Tests (Automation Framework)
### Option A: Xcode
1. Open the Test navigator in Xcode.
2. Run all tests in **ShopperAppUITests**.

### Option B: Command Line
1. From the project root (where the `.xcodeproj` lives), run:
   ```bash
   xcodebuild \
     -scheme ShopperApp \
     -sdk iphonesimulator \
     -destination "platform=iOS Simulator,name=iPhone 15" \
     test
   ```

## Notes
- The UI tests use `accessibilityIdentifier` values defined in `ShopperApp/Resources/AccessibilityIdentifiers.swift`.
- The product catalog is mocked in `ShopperApp/Services/MockProductService.swift`.
- The cart total formatting uses USD currency.
