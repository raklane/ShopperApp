import SwiftUI

// MARK: - Login View
// Presents username and password fields for login.
struct LoginView: View {
    // View model that handles login validation.
    @StateObject private var viewModel = LoginViewModel()

    // Access shared app store.
    @EnvironmentObject private var store: AppStore

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome Back")
                .font(.largeTitle)
                .bold()

            Text("Sign in to continue shopping")
                .foregroundColor(.secondary)

            TextField("Username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .accessibilityIdentifier(AccessibilityIdentifiers.usernameField)

            SecureField("Password", text: $viewModel.password)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .accessibilityIdentifier(AccessibilityIdentifiers.passwordField)

            Button(action: {
                viewModel.login(store: store)
            }) {
                Text("Login")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .accessibilityIdentifier(AccessibilityIdentifiers.loginButton)

            Spacer()
        }
        .padding()
        .alert("Login Error", isPresented: $viewModel.showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage)
        }
        .accessibilityIdentifier(AccessibilityIdentifiers.loginErrorAlert)
    }
}
