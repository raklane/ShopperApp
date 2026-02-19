import Foundation
import Combine

// MARK: - App Store
// Central state container used across the app.
final class AppStore: ObservableObject {
    // Published session state for login/logout flows.
    @Published var session: UserSession

    // Published list of all products for browsing.
    @Published var products: [Product]

    // Published cart items for checkout.
    @Published var cartItems: [CartItem]

    // Service used to load products.
    private let productService: MockProductService

    // Initializes the store with default values for the demo.
    init(productService: MockProductService = MockProductService()) {
        self.productService = productService
        self.session = UserSession(isLoggedIn: false, username: "")
        self.products = productService.fetchProducts()
        self.cartItems = []
    }

    // Adds a product to the cart or increments quantity if already present.
    func addToCart(product: Product) {
        if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            cartItems[index].quantity += 1
        } else {
            cartItems.append(CartItem(product: product, quantity: 1))
        }
    }

    // Removes a product from the cart entirely.
    func removeFromCart(productId: UUID) {
        cartItems.removeAll { $0.product.id == productId }
    }

    // Decrements quantity for a product and removes it if quantity hits zero.
    func decrement(productId: UUID) {
        guard let index = cartItems.firstIndex(where: { $0.product.id == productId }) else { return }
        let updatedQuantity = cartItems[index].quantity - 1
        if updatedQuantity <= 0 {
            cartItems.remove(at: index)
        } else {
            cartItems[index].quantity = updatedQuantity
        }
    }

    // Clears the cart after checkout.
    func clearCart() {
        cartItems.removeAll()
    }

    // Computes the total cart price.
    func cartTotal() -> Double {
        cartItems.reduce(0) { partial, item in
            partial + (item.product.price * Double(item.quantity))
        }
    }
}
