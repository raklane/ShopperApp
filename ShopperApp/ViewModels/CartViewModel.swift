import Foundation

// MARK: - Cart View Model
// Provides cart formatting helpers for the UI.
final class CartViewModel: ObservableObject {
    // Formats a currency value for display in the UI.
    func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: value)) ?? "$0.00"
    }
}
