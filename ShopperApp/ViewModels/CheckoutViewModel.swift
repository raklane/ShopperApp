import Foundation

// MARK: - Checkout View Model
// Coordinates checkout completion state.
final class CheckoutViewModel: ObservableObject {
    // Indicates if the checkout success alert should be visible.
    @Published var showSuccessAlert: Bool = false

    // Completes checkout and triggers the success alert.
    func completeCheckout(store: AppStore) {
        store.clearCart()
        showSuccessAlert = true
    }
}
