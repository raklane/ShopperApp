import SwiftUI

// MARK: - App Entry
// Launches the app and decides whether to show login or the main UI.
@main
struct ShopperApp: App {
    // Shared app store for state management.
    @StateObject private var store = AppStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}

// MARK: - Root View
// Switches between login and main content based on session state.
struct RootView: View {
    // Access shared state from the environment.
    @EnvironmentObject private var store: AppStore

    var body: some View {
        Group {
            if store.session.isLoggedIn {
                MainTabView()
            } else {
                LoginView()
            }
        }
    }
}
