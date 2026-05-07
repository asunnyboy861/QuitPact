import Foundation
import Observation

@Observable
final class AccountabilityPartnerManager {
    var partners: [UserProfile] = []
    var pendingRequests: [PartnerRequest] = []
    var group: AccountabilityGroup?
    var isLoading = false

    func sendPartnerRequest(to userId: String, message: String) async throws {
        isLoading = true
        defer { isLoading = false }
    }

    func acceptPartnerRequest(_ request: PartnerRequest) async throws {
        isLoading = true
        defer { isLoading = false }
    }

    func declinePartnerRequest(_ request: PartnerRequest) async throws {
        isLoading = true
        defer { isLoading = false }
    }

    func createGroup(name: String, memberIds: [String]) async throws -> AccountabilityGroup {
        isLoading = true
        defer { isLoading = false }
        let myId = UserDefaults.standard.string(forKey: "userId") ?? ""
        let allMembers = [myId] + memberIds
        let group = AccountabilityGroup(
            id: UUID().uuidString,
            name: name,
            members: allMembers,
            createdAt: .now,
            challengeId: nil
        )
        self.group = group
        return group
    }

    func removePartner(userId: String) async throws {
        partners.removeAll { $0.id == userId }
    }
}
