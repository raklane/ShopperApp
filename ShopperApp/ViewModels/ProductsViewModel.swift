import Foundation

// MARK: - Products View Model
// Handles filtering and presentation logic for products.
final class ProductsViewModel: ObservableObject {
    // Search text for filtering products.
    @Published var searchText: String = ""

    // Returns products filtered by search text.
    func filteredProducts(from products: [Product]) -> [Product] {
        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else {
            return products
        }

        let lowercased = searchText.lowercased()
        return products.filter {
            $0.name.lowercased().contains(lowercased) ||
            $0.summary.lowercased().contains(lowercased) ||
            $0.category.lowercased().contains(lowercased)
        }
    }
}
