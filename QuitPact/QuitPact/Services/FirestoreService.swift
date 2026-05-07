import Foundation
import Observation

@Observable
final class FirestoreService {
    var isLoading = false

    func fetchUserProfile(userId: String) async throws -> UserProfile? {
        isLoading = true
        defer { isLoading = false }
        return UserProfile(id: userId, displayName: "User")
    }

    func updateDaysSmokeFree(userId: String, days: Int) async throws {
        isLoading = true
        defer { isLoading = false }
    }

    func saveFCMToken(userId: String, token: String) async throws {
        isLoading = true
        defer { isLoading = false }
    }
}
