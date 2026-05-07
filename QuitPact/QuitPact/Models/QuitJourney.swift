import SwiftData
import Foundation

@Model
final class QuitJourney {
    var id: UUID
    var userId: String
    var quitDate: Date
    var cigarettesPerDay: Int
    var pricePerPack: Double
    var cigarettesPerPack: Int
    var currency: String
    var isActive: Bool
    var relapseCount: Int
    var createdAt: Date
    var updatedAt: Date

    @Relationship(deleteRule: .cascade, inverse: \CravingLog.journey)
    var cravings: [CravingLog]

    @Relationship(deleteRule: .cascade, inverse: \Milestone.journey)
    var milestones: [Milestone]

    @Relationship(deleteRule: .cascade, inverse: \RelapseRecord.journey)
    var relapses: [RelapseRecord]

    init(userId: String, quitDate: Date = .now, cigarettesPerDay: Int = 20,
         pricePerPack: Double = 8.0, cigarettesPerPack: Int = 20) {
        self.id = UUID()
        self.userId = userId
        self.quitDate = quitDate
        self.cigarettesPerDay = cigarettesPerDay
        self.pricePerPack = pricePerPack
        self.cigarettesPerPack = cigarettesPerPack
        self.currency = "USD"
        self.isActive = true
        self.relapseCount = 0
        self.createdAt = .now
        self.updatedAt = .now
        self.cravings = []
        self.milestones = []
        self.relapses = []
    }

    var daysSmokeFree: Int {
        max(0, Calendar.current.dateComponents([.day], from: quitDate, to: .now).day ?? 0)
    }

    var hoursSmokeFree: Int {
        max(0, Calendar.current.dateComponents([.hour], from: quitDate, to: .now).hour ?? 0)
    }

    var minutesSmokeFree: Int {
        max(0, Calendar.current.dateComponents([.minute], from: quitDate, to: .now).minute ?? 0)
    }

    var moneySaved: Double {
        let days = Double(daysSmokeFree)
        let dailyCost = pricePerPack / Double(cigarettesPerPack) * Double(cigarettesPerDay)
        return days * dailyCost
    }

    var cigarettesAvoided: Int {
        daysSmokeFree * cigarettesPerDay
    }

    var lifeRegainedMinutes: Int {
        daysSmokeFree * 11
    }
}
