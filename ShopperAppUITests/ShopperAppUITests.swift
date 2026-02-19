import XCTest

// MARK: - Shopper App UI Tests
// Contains end-to-end tests for login, browsing, cart, checkout, and logout.
final class ShopperAppUITests: UITestBase {
    // Verifies successful login transitions to the main tab view.
    func testLoginSuccessNavigatesToProducts() {
        login()
        let productsTab = app.tabBars.buttons["Products"]
        XCTAssertTrue(productsTab.waitForExistence(timeout: 2))
    }

    // Verifies login failure shows the error alert.
    func testLoginFailureShowsAlert() {
        let loginButton = app.buttons[AccessibilityIdentifiers.loginButton]
        XCTAssertTrue(loginButton.waitForExistence(timeout: 2))
        loginButton.tap()

        let alert = app.alerts["Login Error"]
        XCTAssertTrue(alert.waitForExistence(timeout: 2))
    }

    // Verifies product list is displayed after login.
    func testProductsListLoads() {
        login()
        let productsList = app.tables[AccessibilityIdentifiers.productsList]
        XCTAssertTrue(productsList.waitForExistence(timeout: 2))
        XCTAssertTrue(productsList.cells.count > 0)
    }

    // Verifies search filters the product list.
    func testSearchFiltersProducts() {
        login()
        let searchField = app.textFields[AccessibilityIdentifiers.productSearchField]
        XCTAssertTrue(searchField.waitForExistence(timeout: 2))
        searchField.tap()
        searchField.typeText("Drone")

        let droneText = app.staticTexts["Glide Drone"]
        XCTAssertTrue(droneText.waitForExistence(timeout: 2))
    }

    // Verifies adding a product makes it appear in the cart.
    func testAddToCartUpdatesCartList() {
        login()
        addProduct(named: "Aurora Headphones")
        goToCartTab()

        let cartList = app.tables[AccessibilityIdentifiers.cartList]
        XCTAssertTrue(cartList.waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Aurora Headphones"].exists)
    }

    // Verifies adding the same product twice increments the quantity.
    func testAddMultipleItemsIncrementsCount() {
        login()
        addProduct(named: "Nimbus Speaker")
        addProduct(named: "Nimbus Speaker")
        goToCartTab()

        let quantityLabel = app.staticTexts["Qty: 2"]
        XCTAssertTrue(quantityLabel.waitForExistence(timeout: 2))
    }

    // Verifies removing a product clears it from the cart.
    func testRemoveFromCart() {
        login()
        addProduct(named: "Orbit Smartwatch")
        goToCartTab()

        removeProduct(named: "Orbit Smartwatch")
        let emptyText = app.staticTexts["Your cart is empty"]
        XCTAssertTrue(emptyText.waitForExistence(timeout: 2))
    }

    // Verifies checkout clears the cart and shows success alert.
    func testCheckoutClearsCartAndShowsSuccess() {
        login()
        addProduct(named: "Comet Laptop Stand")
        goToCartTab()

        let checkoutButton = app.buttons[AccessibilityIdentifiers.checkoutButton]
        XCTAssertTrue(checkoutButton.waitForExistence(timeout: 2))
        checkoutButton.tap()

        let alert = app.alerts["Order Complete"]
        XCTAssertTrue(alert.waitForExistence(timeout: 2))
        alert.buttons["OK"].tap()

        XCTAssertTrue(app.staticTexts["Your cart is empty"].exists)
    }

    // Verifies cart total matches the price of items added.
    func testCartTotalCalculation() {
        login()
        addProduct(named: "Breeze Mouse")
        addProduct(named: "Halo Desk Lamp")
        goToCartTab()

        let totalLabel = app.staticTexts[AccessibilityIdentifiers.cartTotalLabel]
        XCTAssertTrue(totalLabel.waitForExistence(timeout: 2))
        XCTAssertEqual(totalLabel.label, "$69.74")
    }

    // Verifies logout returns the user to the login screen.
    func testLogoutReturnsToLogin() {
        login()
        goToAccountTab()

        let logoutButton = app.buttons[AccessibilityIdentifiers.logoutButton]
        XCTAssertTrue(logoutButton.waitForExistence(timeout: 2))
        logoutButton.tap()

        let usernameField = app.textFields[AccessibilityIdentifiers.usernameField]
        XCTAssertTrue(usernameField.waitForExistence(timeout: 2))
    }
}
