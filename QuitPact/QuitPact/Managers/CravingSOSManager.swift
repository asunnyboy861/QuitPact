import Foundation
import Observation

@Observable
final class CravingSOSManager {
    var isSendingSOS = false
    var lastSOSDate: Date?
    var activeSOS: SOSAlert?
    var sosResponses: [SOSResponse] = []

    func sendSOS(partnerIds: [String], intensity: Int, trigger: String?) async throws {
        isSendingSOS = true
        defer { isSendingSOS = false }

        let myId = UserDefaults.standard.string(forKey: "userId") ?? ""
        let myName = UserDefaults.standard.string(forKey: "displayName") ?? "A friend"

        let sos = SOSAlert(
            id: UUID().uuidString,
            fromUserId: myId,
            fromDisplayName: myName,
            intensity: intensity,
            trigger: trigger,
            timestamp: .now,
            isResolved: false,
            responses: []
        )
        activeSOS = sos
        lastSOSDate = .now
    }

    func respondToSOS(sosId: String, message: String, type: SOSResponse.ResponseType) async throws {
        let myId = UserDefaults.standard.string(forKey: "userId") ?? ""
        let response = SOSResponse(
            fromUserId: myId,
            message: message,
            type: type.rawValue,
            timestamp: .now
        )
        sosResponses.append(response)
    }

    func resolveSOS() {
        activeSOS = nil
    }
}
