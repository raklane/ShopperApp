import Foundation

// MARK: - User Session Model
// Represents the current user's login state and basic profile information.
struct UserSession {
    // Indicates if the user is currently logged in.
    var isLoggedIn: Bool

    // The username used to log in.
    var username: String
}
