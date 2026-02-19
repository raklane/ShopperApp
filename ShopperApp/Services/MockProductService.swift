import Foundation

// MARK: - Mock Product Service
// Provides a static list of products for the demo app.
final class MockProductService {
    // Returns the list of products used by the app.
    func fetchProducts() -> [Product] {
        return [
            Product(id: UUID(), name: "Aurora Headphones", summary: "Noise cancelling, 30hr battery", price: 199.99, category: "Audio"),
            Product(id: UUID(), name: "Nimbus Speaker", summary: "Portable bluetooth speaker", price: 89.00, category: "Audio"),
            Product(id: UUID(), name: "Orbit Smartwatch", summary: "Fitness tracking + GPS", price: 149.50, category: "Wearables"),
            Product(id: UUID(), name: "Pulse Fitness Band", summary: "Heart-rate and sleep tracking", price: 59.99, category: "Wearables"),
            Product(id: UUID(), name: "Comet Laptop Stand", summary: "Ergonomic aluminum stand", price: 49.00, category: "Accessories"),
            Product(id: UUID(), name: "Halo Desk Lamp", summary: "Dimmable LED lighting", price: 39.75, category: "Home"),
            Product(id: UUID(), name: "Lumen Keyboard", summary: "Mechanical RGB keyboard", price: 129.00, category: "Accessories"),
            Product(id: UUID(), name: "Breeze Mouse", summary: "Silent click wireless mouse", price: 29.99, category: "Accessories"),
            Product(id: UUID(), name: "Solar Power Bank", summary: "20,000mAh portable charger", price: 69.00, category: "Power"),
            Product(id: UUID(), name: "Glide Drone", summary: "HD camera quadcopter", price: 299.00, category: "Gadgets")
        ]
    }
}
