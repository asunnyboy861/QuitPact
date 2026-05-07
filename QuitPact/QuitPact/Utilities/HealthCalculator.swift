import Foundation

struct HealthCalculator {
    static func bloodOxygenLevel(daysSmokeFree: Int) -> Double {
        let baseLevel = 85.0
        let maxLevel = 98.0
        let improvement = min(Double(daysSmokeFree) / 2.0, maxLevel - baseLevel)
        return baseLevel + improvement
    }

    static func heartRateRecovery(daysSmokeFree: Int) -> Double {
        let baseBPM = 80.0
        let targetBPM = 70.0
        let improvement = min(Double(daysSmokeFree) / 30.0, baseBPM - targetBPM)
        return baseBPM - improvement
    }

    static func lungFunctionPercent(daysSmokeFree: Int) -> Double {
        let basePercent = 70.0
        let targetPercent = 100.0
        let improvement = min(Double(daysSmokeFree) / 90.0, targetPercent - basePercent)
        return basePercent + improvement
    }

    static func dangerDayScore(daysSmokeFree: Int, cravingCount: Int, avgIntensity: Double) -> Double {
        let dayRisk = knownDangerDays.contains(daysSmokeFree) ? 0.3 : 0.0
        let cravingRisk = min(Double(cravingCount) / 5.0, 0.4)
        let intensityRisk = min(avgIntensity / 10.0, 0.3)
        return dayRisk + cravingRisk + intensityRisk
    }

    static var knownDangerDays: Set<Int> {
        [3, 7, 14, 30, 90]
    }

    static func isDangerDay(daysSmokeFree: Int) -> Bool {
        knownDangerDays.contains(daysSmokeFree)
    }
}
