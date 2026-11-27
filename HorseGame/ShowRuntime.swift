import CoreGraphics
import Foundation

/// In-world show course state (P13) — scored from GameScene movement near arena props.
struct ShowRuntime: Equatable {
    var kind: ShowKind
    var active: Bool = false
    var score: Int = 0
    var faults: Int = 0
    var cleared: Int = 0
    var targetClears: Int = 3
    var elapsed: TimeInterval = 0
    var lastClearAt: TimeInterval = -10
    /// Jump fence world positions / barrel spots / race checkpoints.
    var markers: [CGPoint] = []
    var hit: [Bool] = []

    static func start(_ kind: ShowKind) -> ShowRuntime {
        let markers: [CGPoint]
        switch kind {
        case .jumping:
            let c = WorldPlace.jumpArena.point
            markers = [
                CGPoint(x: c.x - 40, y: c.y - 10),
                CGPoint(x: c.x, y: c.y - 2),
                CGPoint(x: c.x + 40, y: c.y + 6)
            ]
        case .barrel:
            let c = WorldPlace.barrelArena.point
            markers = (0..<3).map { i in
                let ang = CGFloat(i) * (.pi * 2 / 3)
                return CGPoint(x: c.x + cos(ang) * 45, y: c.y + sin(ang) * 30)
            }
        case .dressage:
            let c = WorldPlace.dressageArena.point
            markers = [
                CGPoint(x: c.x, y: c.y + 35),
                CGPoint(x: c.x + 40, y: c.y),
                CGPoint(x: c.x, y: c.y - 35),
                CGPoint(x: c.x - 40, y: c.y)
            ]
        case .racing:
            let c = WorldPlace.raceTrack.point
            markers = [
                CGPoint(x: c.x - 60, y: c.y),
                CGPoint(x: c.x, y: c.y + 20),
                CGPoint(x: c.x + 60, y: c.y),
                CGPoint(x: c.x, y: c.y - 20)
            ]
        }
        return ShowRuntime(
            kind: kind,
            active: true,
            score: kind == .dressage ? 20 : 0,
            faults: 0,
            cleared: 0,
            targetClears: markers.count,
            elapsed: 0,
            lastClearAt: -10,
            markers: markers,
            hit: Array(repeating: false, count: markers.count)
        )
    }

    mutating func tick(dt: TimeInterval, position: CGPoint, gait: Gait, airborne: Bool) {
        guard active else { return }
        elapsed += dt
        for i in markers.indices where !hit[i] {
            let d = hypot(position.x - markers[i].x, position.y - markers[i].y)
            let radius: CGFloat = kind == .jumping ? 28 : kind == .barrel ? 22 : 30
            guard d < radius else { continue }
            // Jumping needs air or canter+; dressage prefers dressage gaits
            switch kind {
            case .jumping:
                if airborne || gait.rawValue >= Gait.canter.rawValue {
                    hit[i] = true
                    cleared += 1
                    score += 15
                    lastClearAt = elapsed
                } else if d < 14 {
                    faults += 4
                    hit[i] = true // rail down / refusal counted
                    lastClearAt = elapsed
                }
            case .barrel:
                hit[i] = true
                cleared += 1
                score += 12
                if gait == .halt { faults += 3 }
                lastClearAt = elapsed
            case .dressage:
                if gait.isDressage {
                    hit[i] = true
                    cleared += 1
                    score += 14
                } else if d < 16 {
                    // mark but lower points
                    hit[i] = true
                    cleared += 1
                    score += 6
                    faults += 2
                }
                lastClearAt = elapsed
            case .racing:
                if gait == .gallop || gait == .canter {
                    hit[i] = true
                    cleared += 1
                    score += gait == .gallop ? 16 : 10
                    lastClearAt = elapsed
                }
            }
        }
        if cleared >= targetClears && elapsed - lastClearAt > 0.4 {
            active = false
            score = max(0, min(100, score - faults))
        }
        // Time cap
        if elapsed > 90 {
            active = false
            score = max(0, min(100, score - faults - 5))
        }
    }

    var finished: Bool { !active }
    var progressText: String {
        let left = max(0, Int(90 - elapsed))
        return "\(cleared)/\(targetClears) · \(score)pts · \(faults)f · \(left)s"
    }
}
