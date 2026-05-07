import Foundation
import Observation

@Observable
final class GroupChallengeManager {
    var activeChallenges: [Challenge] = []
    var groupLeaderboard: [LeaderboardEntry] = []
    var isLoading = false

    func createChallenge(groupId: String, type: Challenge.ChallengeType,
                         durationDays: Int) async throws -> Challenge {
        isLoading = true
        defer { isLoading = false }

        let startDate = Date()
        let endDate = Calendar.current.date(byAdding: .day, value: durationDays, to: startDate)!

        let challenge = Challenge(
            id: UUID().uuidString,
            groupId: groupId,
            type: type.rawValue,
            duration: durationDays,
            startDate: startDate,
            endDate: endDate,
            participants: [],
            progress: [:],
            isCompleted: false
        )
        activeChallenges.append(challenge)
        return challenge
    }

    func updateProgress(challengeId: String, userId: String, value: Double) {
        if let index = activeChallenges.firstIndex(where: { $0.id == challengeId }) {
            activeChallenges[index].progress[userId] = value
        }
    }

    func fetchLeaderboard(challengeId: String) -> [LeaderboardEntry] {
        guard let challenge = activeChallenges.first(where: { $0.id == challengeId }) else { return [] }
        let sorted = challenge.progress.sorted { $0.value > $1.value }
        var entries: [LeaderboardEntry] = []
        for (index, item) in sorted.enumerated() {
            entries.append(LeaderboardEntry(
                id: item.key,
                userId: item.key,
                displayName: "User",
                score: item.value,
                rank: index + 1
            ))
        }
        groupLeaderboard = entries
        return entries
    }
}
