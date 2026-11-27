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
        let h = Int(hour) % 24
        let suffix = h >= 12 ? "PM" : "AM"
        let twelve = h % 12 == 0 ? 12 : h % 12
        return "Day \(dayIndex) · \(twelve):00 \(suffix)"
    }

    var isNight: Bool { hour < 6 || hour >= 20 }
}
