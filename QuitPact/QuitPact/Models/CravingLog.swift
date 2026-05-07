import SwiftData
import Foundation

@Model
final class CravingLog {
    var id: UUID
    var timestamp: Date
    var intensity: Int
    var trigger: String?
    var wasResisted: Bool
    var sosSent: Bool
    var journey: QuitJourney?

    init(intensity: Int, trigger: String? = nil, wasResisted: Bool = true, sosSent: Bool = false) {
        self.id = UUID()
        self.timestamp = .now
        self.intensity = intensity
        self.trigger = trigger
        self.wasResisted = wasResisted
        self.sosSent = sosSent
    }
}
