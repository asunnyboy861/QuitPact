import SwiftData
import Foundation
import Observation

@Observable
final class MilestoneManager {
    var nextMilestone: Milestone.MilestoneType?
    var progressToNext: Double = 0
    var daysToNext: Int = 0

    func checkMilestones(journey: QuitJourney, context: ModelContext) {
        let daysFree = journey.daysSmokeFree
        let allTypes = Milestone.MilestoneType.allCases.sorted { $0.requiredDays < $1.requiredDays }

        let reachedTypes = allTypes.filter { $0.requiredDays <= daysFree }
        let reachedRawValues = Set(journey.milestones.map { $0.type })

        for milestoneType in reachedTypes {
            if !reachedRawValues.contains(milestoneType.rawValue) {
                let milestone = Milestone(type: milestoneType)
                milestone.journey = journey
                context.insert(milestone)
            }
        }

        let unreached = allTypes.filter { $0.requiredDays > daysFree }
        if let next = unreached.first {
            nextMilestone = next
            daysToNext = next.requiredDays - daysFree
            if let previous = reachedTypes.last {
                let range = next.requiredDays - previous.requiredDays
                let progress = Double(daysFree - previous.requiredDays)
                progressToNext = range > 0 ? progress / Double(range) : 0
            } else {
                progressToNext = Double(daysFree) / Double(next.requiredDays)
            }
        }

        try? context.save()
    }
}
