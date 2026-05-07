import SwiftData
import Foundation

@Model
final class Milestone {
    var id: UUID
    var type: String
    var reachedAt: Date
    var isCelebrated: Bool
    var journey: QuitJourney?

    enum MilestoneType: String, CaseIterable {
        case oneHour = "1_hour"
        case oneDay = "1_day"
        case threeDays = "3_days"
        case oneWeek = "1_week"
        case twoWeeks = "2_weeks"
        case oneMonth = "1_month"
        case threeMonths = "3_months"
        case sixMonths = "6_months"
        case oneYear = "1_year"

        var displayName: String {
            switch self {
            case .oneHour: return "1 Hour"
            case .oneDay: return "1 Day"
            case .threeDays: return "3 Days"
            case .oneWeek: return "1 Week"
            case .twoWeeks: return "2 Weeks"
            case .oneMonth: return "1 Month"
            case .threeMonths: return "3 Months"
            case .sixMonths: return "6 Months"
            case .oneYear: return "1 Year"
            }
        }

        var requiredDays: Int {
            switch self {
            case .oneHour: return 0
            case .oneDay: return 1
            case .threeDays: return 3
            case .oneWeek: return 7
            case .twoWeeks: return 14
            case .oneMonth: return 30
            case .threeMonths: return 90
            case .sixMonths: return 180
            case .oneYear: return 365
            }
        }
    }

    init(type: MilestoneType) {
        self.id = UUID()
        self.type = type.rawValue
        self.reachedAt = .now
        self.isCelebrated = false
    }
}
