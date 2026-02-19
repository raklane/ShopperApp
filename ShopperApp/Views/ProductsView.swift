import SwiftUI

// MARK: - Products View
// Shows the list of products and allows adding them to the cart.
struct ProductsView: View {
    // Access shared app state.
    @EnvironmentObject private var store: AppStore

    // View model handles search filtering.
    @StateObject private var viewModel = ProductsViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                TextField("Search products", text: $viewModel.searchText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .accessibilityIdentifier(AccessibilityIdentifiers.productSearchField)

                List {
                    ForEach(viewModel.filteredProducts(from: store.products)) { product in
                        ProductRowView(product: product)
                    }
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.productsList)
            }
            .navigationTitle("Products")
        }
    }
}
