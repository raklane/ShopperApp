import XCTest

// MARK: - UI Test Base
// Base class providing common helpers for UI tests.
class UITestBase: XCTestCase {
    // Shared instance of the app for UI interactions.
    let app = XCUIApplication()

    // Runs before each test to launch the app.
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app.launch()
    }

    // Logs in using a default set of credentials.
    func login(username: String = "demo", password: String = "demo123") {
        let usernameField = app.textFields[AccessibilityIdentifiers.usernameField]
        XCTAssertTrue(usernameField.waitForExistence(timeout: 2))
        usernameField.tap()
        usernameField.typeText(username)

        let passwordField = app.secureTextFields[AccessibilityIdentifiers.passwordField]
        XCTAssertTrue(passwordField.waitForExistence(timeout: 2))
        passwordField.tap()
        passwordField.typeText(password)

        let loginButton = app.buttons[AccessibilityIdentifiers.loginButton]
        XCTAssertTrue(loginButton.waitForExistence(timeout: 2))
        loginButton.tap()
    }

    // Navigates to the Products tab.
    func goToProductsTab() {
        let productsTab = app.tabBars.buttons["Products"]
        XCTAssertTrue(productsTab.waitForExistence(timeout: 2))
        productsTab.tap()
    }

    // Navigates to the Cart tab.
    func goToCartTab() {
        let cartTab = app.tabBars.buttons["Cart"]
        XCTAssertTrue(cartTab.waitForExistence(timeout: 2))
        cartTab.tap()
    }

    // Navigates to the Account tab.
    func goToAccountTab() {
        let accountTab = app.tabBars.buttons["Account"]
        XCTAssertTrue(accountTab.waitForExistence(timeout: 2))
        accountTab.tap()
    }

    // Taps the add-to-cart button for a given product name.
    func addProduct(named name: String) {
        let normalized = name.replacingOccurrences(of: " ", with: "_").lowercased()
        let buttonId = "product.add.\(normalized)"
        let addButton = app.buttons[buttonId]
        XCTAssertTrue(addButton.waitForExistence(timeout: 2))
        addButton.tap()
    }

    // Taps the remove button for a given product name.
    func removeProduct(named name: String) {
        let normalized = name.replacingOccurrences(of: " ", with: "_").lowercased()
        let buttonId = "cart.remove.\(normalized)"
        let removeButton = app.buttons[buttonId]
        XCTAssertTrue(removeButton.waitForExistence(timeout: 2))
        removeButton.tap()
    }
}
