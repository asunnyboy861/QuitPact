import Foundation
import Observation

@Observable
final class FirebaseAuthService {
    var isSignedIn = false
    var userId: String?
    var displayName: String?
    var isLoading = false

    init() {
        userId = UserDefaults.standard.string(forKey: "userId")
        displayName = UserDefaults.standard.string(forKey: "displayName")
        isSignedIn = userId != nil
    }

    func signInWithApple() async throws {
        isLoading = true
        defer { isLoading = false }
        let newId = UUID().uuidString
        userId = newId
        displayName = "User"
        isSignedIn = true
        UserDefaults.standard.set(newId, forKey: "userId")
        UserDefaults.standard.set("User", forKey: "displayName")
    }

    func signInWithEmail(email: String, password: String) async throws {
        isLoading = true
        defer { isLoading = false }
        let newId = UUID().uuidString
        userId = newId
        displayName = email.components(separatedBy: "@").first ?? "User"
        isSignedIn = true
        UserDefaults.standard.set(newId, forKey: "userId")
        UserDefaults.standard.set(displayName, forKey: "displayName")
    }

    func signOut() {
        userId = nil
        displayName = nil
        isSignedIn = false
        UserDefaults.standard.removeObject(forKey: "userId")
        UserDefaults.standard.removeObject(forKey: "displayName")
    }

    func updateDisplayName(_ name: String) {
        displayName = name
        UserDefaults.standard.set(name, forKey: "displayName")
    }
}
