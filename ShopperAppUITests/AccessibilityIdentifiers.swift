import Foundation

// MARK: - Accessibility Identifiers (Test Copy)
// A test-side copy to avoid importing the app module.
enum AccessibilityIdentifiers {
    // Login screen identifiers.
    static let usernameField = "login.username"
    static let passwordField = "login.password"
    static let loginButton = "login.button"
    static let loginErrorAlert = "login.error.alert"

    // Main tab identifiers.
    static let productsTab = "tab.products"
    static let cartTab = "tab.cart"
    static let accountTab = "tab.account"

    // Products screen identifiers.
    static let productsList = "products.list"
    static let productSearchField = "products.search"

    // Cart screen identifiers.
    static let cartList = "cart.list"
    static let cartTotalLabel = "cart.total"
    static let checkoutButton = "cart.checkout"

    // Account screen identifiers.
    static let logoutButton = "account.logout"
}
