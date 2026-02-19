import Foundation

// MARK: - Login View Model
// Handles login form validation and updates the app session.
final class LoginViewModel: ObservableObject {
    // Input for the username field.
    @Published var username: String = ""

    // Input for the password field.
    @Published var password: String = ""

    // Whether an error alert should be shown.
    @Published var showError: Bool = false

    // Error message shown when login fails.
    @Published var errorMessage: String = ""

    // Attempts to login using mock validation.
    func login(store: AppStore) {
        // Simple validation for demo purposes.
        guard !username.isEmpty, !password.isEmpty, password.count >= 4 else {
            errorMessage = "Enter a username and a password with at least 4 characters."
            showError = true
            return
        }

        // Update session to logged in.
        store.session = UserSession(isLoggedIn: true, username: username)
        // Clear credentials after successful login.
        username = ""
        password = ""
    }
}
