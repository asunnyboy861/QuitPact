import Foundation

struct UserProfile: Codable, Identifiable {
    let id: String
    var displayName: String
    var photoURL: String?
    var daysSmokeFree: Int
    var partners: [String]
    var createdAt: Date

    init(id: String, displayName: String, photoURL: String? = nil) {
        self.id = id
        self.displayName = displayName
        self.photoURL = photoURL
        self.daysSmokeFree = 0
        self.partners = []
        self.createdAt = .now
    }
}

struct PartnerRequest: Identifiable, Codable {
    let id: String
    let fromUserId: String
    let fromDisplayName: String
    let message: String
    let createdAt: Date
}

struct AccountabilityGroup: Identifiable, Codable {
    let id: String
    let name: String
    let members: [String]
    let createdAt: Date
    let challengeId: String?
}

struct SOSAlert: Codable, Identifiable {
    let id: String
    let fromUserId: String
    let fromDisplayName: String
    let intensity: Int
    let trigger: String?
    let timestamp: Date
    var isResolved: Bool
    var responses: [SOSResponse]
}

struct SOSResponse: Codable {
    let fromUserId: String
    let message: String
    let type: String
    let timestamp: Date

    enum ResponseType: String {
        case text = "text"
        case emoji = "emoji"
        case call = "call"
    }
}

struct Challenge: Identifiable, Codable {
    let id: String
    let groupId: String
    let type: String
    let duration: Int
    let startDate: Date
    let endDate: Date
    let participants: [String]
    var progress: [String: Double]
    var isCompleted: Bool

    enum ChallengeType: String, CaseIterable {
        case longestStreak = "longest_streak"
        case moneySaved = "money_saved"
        case cravingResisted = "craving_resisted"
        case checkInStreak = "check_in_streak"

        var displayName: String {
            switch self {
            case .longestStreak: return "Longest Streak"
            case .moneySaved: return "Money Saved"
            case .cravingResisted: return "Cravings Resisted"
            case .checkInStreak: return "Check-in Streak"
            }
        }
    }
}

struct LeaderboardEntry: Identifiable {
    let id: String
    let userId: String
    let displayName: String
    let score: Double
    let rank: Int
}
