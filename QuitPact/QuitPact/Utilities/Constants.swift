import Foundation

enum Constants {
    static let bundlePrefix = "com.zzoutuo.QuitPact"
    static let monthlyProductID = "com.zzoutuo.QuitPact.pro.monthly"
    static let yearlyProductID = "com.zzoutuo.QuitPact.pro.yearly"

    static let supportURL = "https://asunnyboy861.github.io/QuitPact/support.html"
    static let privacyURL = "https://asunnyboy861.github.io/QuitPact/privacy.html"
    static let termsURL = "https://asunnyboy861.github.io/QuitPact/terms.html"

    static let maxFreePartners = 1

    enum Triggers {
        static let all = [
            "Stress", "Boredom", "Social", "Alcohol",
            "After meal", "Morning", "Break", "Anxiety"
        ]
    }

    enum HealthTimeline: CaseIterable {
        case twentyMinutes
        case eightHours
        case twentyFourHours
        case fortyEightHours
        case threeDays
        case twoWeeks
        case oneMonth
        case threeMonths
        case nineMonths
        case oneYear
        case fiveYears

        var title: String {
            switch self {
            case .twentyMinutes: return "20 Minutes"
            case .eightHours: return "8 Hours"
            case .twentyFourHours: return "24 Hours"
            case .fortyEightHours: return "48 Hours"
            case .threeDays: return "3 Days"
            case .twoWeeks: return "2 Weeks"
            case .oneMonth: return "1 Month"
            case .threeMonths: return "3 Months"
            case .nineMonths: return "9 Months"
            case .oneYear: return "1 Year"
            case .fiveYears: return "5 Years"
            }
        }

        var description: String {
            switch self {
            case .twentyMinutes: return "Heart rate drops to normal"
            case .eightHours: return "Carbon monoxide levels drop by half"
            case .twentyFourHours: return "Heart attack risk begins to decrease"
            case .fortyEightHours: return "Taste and smell improve"
            case .threeDays: return "Breathing becomes easier"
            case .twoWeeks: return "Circulation improves"
            case .oneMonth: return "Lung function improves"
            case .threeMonths: return "Coughing and shortness of breath decrease"
            case .nineMonths: return "Lungs significantly healed"
            case .oneYear: return "Heart disease risk cut in half"
            case .fiveYears: return "Stroke risk reduced to non-smoker level"
            }
        }

        var requiredDays: Int {
            switch self {
            case .twentyMinutes: return 0
            case .eightHours: return 0
            case .twentyFourHours: return 1
            case .fortyEightHours: return 2
            case .threeDays: return 3
            case .twoWeeks: return 14
            case .oneMonth: return 30
            case .threeMonths: return 90
            case .nineMonths: return 270
            case .oneYear: return 365
            case .fiveYears: return 1825
            }
        }
    }
}
