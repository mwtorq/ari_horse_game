import CoreGraphics
import Foundation

enum Gait: Int, CaseIterable, Codable {
    case halt = 0
    case walk
    case trot
    case canter
    case gallop
    case passage
    case piaffe
    case pirouette

    var label: String {
        switch self {
        case .halt: return "Halt"
        case .walk: return "Walk"
        case .trot: return "Trot"
        case .canter: return "Canter"
        case .gallop: return "Gallop"
        case .passage: return "Passage"
        case .piaffe: return "Piaffe"
        case .pirouette: return "Pirouette"
        }
    }

    var speed: CGFloat {
        switch self {
        case .halt, .piaffe: return 0
        case .walk: return 90
        case .trot: return 160
        case .passage: return 110
        case .canter: return 240
        case .pirouette: return 40
        case .gallop: return 320
        }
    }

    var strideHz: CGFloat {
        switch self {
        case .halt: return 0
        case .walk: return 1.6
        case .trot: return 2.4
        case .passage: return 2.0
        case .piaffe: return 2.6
        case .canter: return 2.0
        case .pirouette: return 1.8
        case .gallop: return 2.8
        }
    }

    var isDressage: Bool {
        switch self {
        case .passage, .piaffe, .pirouette: return true
        default: return false
        }
    }

    func stepped(by delta: Int) -> Gait {
        let next = max(0, min(Gait.allCases.count - 1, rawValue + delta))
        return Gait(rawValue: next) ?? .halt
    }
}
