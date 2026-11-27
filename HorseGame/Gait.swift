import CoreGraphics
import Foundation

enum Gait: Int, CaseIterable, Codable {
    case halt = 0
    case walk
    case trot
    case canter
    case gallop

    var label: String {
        switch self {
        case .halt: return "Halt"
        case .walk: return "Walk"
        case .trot: return "Trot"
        case .canter: return "Canter"
        case .gallop: return "Gallop"
        }
    }

    /// World units per second at 1× scale.
    var speed: CGFloat {
        switch self {
        case .halt: return 0
        case .walk: return 90
        case .trot: return 160
        case .canter: return 240
        case .gallop: return 320
        }
    }

    /// Leg cycle Hz for animation.
    var strideHz: CGFloat {
        switch self {
        case .halt: return 0
        case .walk: return 1.6
        case .trot: return 2.4
        case .canter: return 2.0
        case .gallop: return 2.8
        }
    }

    func stepped(by delta: Int) -> Gait {
        let next = max(0, min(Gait.allCases.count - 1, rawValue + delta))
        return Gait(rawValue: next) ?? .halt
    }
}
