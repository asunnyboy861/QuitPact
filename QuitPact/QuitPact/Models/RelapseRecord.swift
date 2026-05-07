import SwiftData
import Foundation

@Model
final class RelapseRecord {
    var id: UUID
    var timestamp: Date
    var trigger: String?
    var mood: String?
    var cigarettesSmoked: Int
    var userNote: String?
    var journeyRestarted: Bool
    var journey: QuitJourney?

    init(trigger: String? = nil, mood: String? = nil,
         cigarettesSmoked: Int = 1, userNote: String? = nil) {
        self.id = UUID()
        self.timestamp = .now
        self.trigger = trigger
        self.mood = mood
        self.cigarettesSmoked = cigarettesSmoked
        self.userNote = userNote
        self.journeyRestarted = false
    }
}
