import SwiftData
import Foundation
import Observation

@Observable
final class RelapseRecoveryManager {
    var showRelapseSupport = false
    var recoveryMessage: String = ""
    var lastRelapseRecord: RelapseRecord?

    private let supportiveMessages = [
        "A slip is not a fall. You're still on your journey.",
        "Every quit attempt makes the next one stronger.",
        "You haven't failed — you've learned. Let's try again.",
        "Most people try 5-7 times before quitting for good. You're getting closer.",
        "One cigarette doesn't erase your progress. Your body is still healing."
    ]

    func handleRelapse(cigarettesSmoked: Int, trigger: String?, context: ModelContext) {
        let record = RelapseRecord(
            trigger: trigger,
            cigarettesSmoked: cigarettesSmoked
        )
        context.insert(record)
        lastRelapseRecord = record

        recoveryMessage = supportiveMessages.randomElement() ?? supportiveMessages[0]
        showRelapseSupport = true

        let descriptor = FetchDescriptor<QuitJourney>(predicate: #Predicate { $0.isActive })
        if let journey = try? context.fetch(descriptor).first {
            journey.relapseCount += 1
            journey.quitDate = .now
            journey.updatedAt = .now
        }

        try? context.save()
    }

    func restartJourney(context: ModelContext) {
        let descriptor = FetchDescriptor<QuitJourney>(predicate: #Predicate { $0.isActive })
        if let journey = try? context.fetch(descriptor).first {
            journey.quitDate = .now
            journey.isActive = true
            journey.updatedAt = .now
        }
        showRelapseSupport = false
        try? context.save()
    }

    func dismissSupport() {
        showRelapseSupport = false
    }
}
