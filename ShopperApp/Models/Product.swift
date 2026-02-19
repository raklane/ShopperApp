import Foundation

// MARK: - Product Model
// Represents a product that can be displayed and purchased in the app.
struct Product: Identifiable, Hashable {
    // Unique identifier for the product.
    let id: UUID

    // Display name for the product.
    let name: String

    // Short description shown in the product list.
    let summary: String

    // Price in dollars for the product.
    let price: Double

    // Category label used for filtering and organization.
    let category: String
}
