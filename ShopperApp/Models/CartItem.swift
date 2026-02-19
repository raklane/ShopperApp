import Foundation

// MARK: - Cart Item Model
// Represents a product and its quantity inside the cart.
struct CartItem: Identifiable, Hashable {
    // The cart item id matches the product id for easier lookups.
    var id: UUID { product.id }

    // The product associated with this cart entry.
    let product: Product

    // The quantity of the product in the cart.
    var quantity: Int
}
