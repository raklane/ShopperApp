import SwiftUI

// MARK: - Account View
// Shows the logged-in user and provides logout.
struct AccountView: View {
    // Access shared app state.
    @EnvironmentObject private var store: AppStore

    var body: some View {
        VStack(spacing: 20) {
            Text("Account")
                .font(.largeTitle)
                .bold()

            Text("Signed in as \(store.session.username)")
                .foregroundColor(.secondary)

            Button(action: {
                store.session = UserSession(isLoggedIn: false, username: "")
                store.clearCart()
            }) {
                Text("Logout")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .accessibilityIdentifier(AccessibilityIdentifiers.logoutButton)

            Spacer()
        }
        .padding()
    }
}
