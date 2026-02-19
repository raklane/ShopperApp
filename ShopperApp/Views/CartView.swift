import SwiftUI

// MARK: - Cart View
// Displays items added to the cart and allows checkout.
struct CartView: View {
    // Access shared app state.
    @EnvironmentObject private var store: AppStore

    // View model for formatting totals.
    @StateObject private var cartViewModel = CartViewModel()

    // View model for checkout behavior.
    @StateObject private var checkoutViewModel = CheckoutViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                if store.cartItems.isEmpty {
                    Text("Your cart is empty")
                        .foregroundColor(.secondary)
                        .padding()

                    Spacer()
                } else {
                    List {
                        ForEach(store.cartItems) { item in
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.product.name)
                                        .font(.headline)

                                    Text(String(format: "$%.2f", item.product.price))
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)

                                    Text("Qty: \(item.quantity)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Button(action: {
                                    store.decrement(productId: item.product.id)
                                }) {
                                    Image(systemName: "minus.circle")
                                        .foregroundColor(.orange)
                                }
                                .buttonStyle(.plain)

                                Button(action: {
                                    store.removeFromCart(productId: item.product.id)
                                }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(.plain)
                                .accessibilityIdentifier(AccessibilityIdentifiers.removeButton(productName: item.product.name))
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .accessibilityIdentifier(AccessibilityIdentifiers.cartList)

                    HStack {
                        Text("Total:")
                            .font(.headline)

                        Spacer()

                        Text(cartViewModel.formatCurrency(store.cartTotal()))
                            .font(.headline)
                            .accessibilityIdentifier(AccessibilityIdentifiers.cartTotalLabel)
                    }
                    .padding([.horizontal, .top])

                    Button(action: {
                        checkoutViewModel.completeCheckout(store: store)
                    }) {
                        Text("Checkout")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding()
                    .accessibilityIdentifier(AccessibilityIdentifiers.checkoutButton)
                }
            }
            .navigationTitle("Cart")
            .alert("Order Complete", isPresented: $checkoutViewModel.showSuccessAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Your order has been placed successfully.")
            }
            .accessibilityIdentifier(AccessibilityIdentifiers.checkoutSuccessAlert)
        }
    }
}
