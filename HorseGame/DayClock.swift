import Foundation

/// 24 real minutes = 24 game hours (Emerald Pasture day cycle).
struct DayClock: Codable, Equatable {
    var dayIndex: Int
    /// 0..<24
    var hour: Double
    /// Accumulated real seconds toward the next game-minute tick.
    var realAccum: TimeInterval

    static let realSecondsPerGameHour: TimeInterval = 60 // 24 min day → 60s per game hour

    static func fresh(startHour: Double = 7) -> DayClock {
        DayClock(dayIndex: 1, hour: startHour, realAccum: 0)
    }

    mutating func advance(realDelta: TimeInterval) {
        realAccum += realDelta
        while realAccum >= Self.realSecondsPerGameHour {
            realAccum -= Self.realSecondsPerGameHour
            hour += 1
            if hour >= 24 {
                hour -= 24
                dayIndex += 1
            }
        }
    }

    var label: String {
        let totalMinutes = Int((hour * 60).rounded(.down))
        let h24 = (totalMinutes / 60) % 24
        let m = totalMinutes % 60
        let suffix = h24 >= 12 ? "PM" : "AM"
        let twelve = h24 % 12 == 0 ? 12 : h24 % 12
        return String(format: "Day %d · %d:%02d %@", dayIndex, twelve, m, suffix)
    }

    var isNight: Bool { hour < 6 || hour >= 20 }
    var skyBlend: Double {
        // 0 day … 1 night for scene tinting
        if hour >= 20 { return min(1, (hour - 20) / 2) }
        if hour < 6 { return min(1, (6 - hour) / 2) }
        if hour < 7 { return max(0, 1 - (hour - 6)) }
        if hour >= 18 { return min(1, (hour - 18) / 2) * 0.55 }
        return 0
    }
}
