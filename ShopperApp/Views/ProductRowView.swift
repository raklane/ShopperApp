import SwiftUI

// MARK: - Product Row View
// Displays a single product row with an add-to-cart button.
struct ProductRowView: View {
    // The product being displayed.
    let product: Product

    // Access shared state to add items to cart.
    @EnvironmentObject private var store: AppStore

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text(product.name)
                    .font(.headline)

                Text(product.summary)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(String(format: "$%.2f", product.price))
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }

            Spacer()

            Button(action: {
                store.addToCart(product: product)
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier(AccessibilityIdentifiers.addToCartButton(productName: product.name))
        }
        .padding(.vertical, 4)
    }
}
