import SwiftUI

// MARK: - Main Tab View
// Presents the main navigation tabs after login.
struct MainTabView: View {
    // Access shared app state.
    @EnvironmentObject private var store: AppStore

    var body: some View {
        TabView {
            ProductsView()
                .tabItem {
                    Label("Products", systemImage: "bag")
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.productsTab)

            CartView()
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }
                .badge(store.cartItems.reduce(0) { $0 + $1.quantity })
                .accessibilityIdentifier(AccessibilityIdentifiers.cartTab)

            AccountView()
                .tabItem {
                    Label("Account", systemImage: "person")
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.accountTab)
        }
    }
}
