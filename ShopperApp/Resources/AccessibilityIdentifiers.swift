import Foundation

// MARK: - Accessibility Identifiers
// Centralized identifiers used by UI tests to locate controls.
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
    static func addToCartButton(productName: String) -> String {
        let normalized = productName.replacingOccurrences(of: " ", with: "_").lowercased()
        return "product.add.\(normalized)"
    }

    // Cart screen identifiers.
    static let cartList = "cart.list"
    static let cartTotalLabel = "cart.total"
    static let checkoutButton = "cart.checkout"
    static func removeButton(productName: String) -> String {
        let normalized = productName.replacingOccurrences(of: " ", with: "_").lowercased()
        return "cart.remove.\(normalized)"
    }

    // Checkout screen identifiers.
    static let checkoutSuccessAlert = "checkout.success.alert"

    // Account screen identifiers.
    static let logoutButton = "account.logout"
}
