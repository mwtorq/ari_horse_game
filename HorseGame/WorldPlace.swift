import CoreGraphics
import Foundation

/// Discoverable hubs. Fast travel unlocks only after first visit (prefs / B4 parity).
enum WorldPlace: String, CaseIterable, Codable, Hashable {
    case house
    case barn
    case pasture
    case washRack
    case lawn
    case townPlaza
    case maryTreats
    case garyTack
    case rayBoutique
    case markEquipment
    case frankGarden
    case rosaHorses
    case juanBreeding
    case jumpArena
    case dressageArena
    case barrelArena
    case raceTrack
    case wildMeadow
    case beach
    case forest
    case orchard
    case gardenPlots
    case well

    var label: String {
        switch self {
        case .house: return "House"
        case .barn: return "Barn"
        case .pasture: return "Pasture"
        case .washRack: return "Wash rack"
        case .lawn: return "Lawn"
        case .townPlaza: return "Town"
        case .maryTreats: return "Mary’s Treats"
        case .garyTack: return "Gary’s Tack"
        case .rayBoutique: return "Ray’s Boutique"
        case .markEquipment: return "Mark’s Equipment"
        case .frankGarden: return "Frank’s Garden"
        case .rosaHorses: return "Rosa’s Horses"
        case .juanBreeding: return "Juan’s Breeding"
        case .jumpArena: return "Jumping"
        case .dressageArena: return "Dressage"
        case .barrelArena: return "Barrels"
        case .raceTrack: return "Racing"
        case .wildMeadow: return "Wild meadow"
        case .beach: return "Beach"
        case .forest: return "Forest"
        case .orchard: return "Orchard"
        case .gardenPlots: return "Garden plots"
        case .well: return "Well"
        }
    }

    /// World coords in ranch space (expanded map).
    var point: CGPoint {
        switch self {
        case .house: return CGPoint(x: 520, y: 980)
        case .barn: return CGPoint(x: 980, y: 1100)
        case .pasture: return CGPoint(x: 1500, y: 900)
        case .washRack: return CGPoint(x: 820, y: 980)
        case .lawn: return CGPoint(x: 640, y: 860)
        case .townPlaza: return CGPoint(x: 2600, y: 1200)
        case .maryTreats: return CGPoint(x: 2480, y: 1320)
        case .garyTack: return CGPoint(x: 2680, y: 1340)
        case .rayBoutique: return CGPoint(x: 2780, y: 1220)
        case .markEquipment: return CGPoint(x: 2740, y: 1080)
        case .frankGarden: return CGPoint(x: 2520, y: 1040)
        case .rosaHorses: return CGPoint(x: 2400, y: 1140)
        case .juanBreeding: return CGPoint(x: 2360, y: 1280)
        case .jumpArena: return CGPoint(x: 1200, y: 420)
        case .dressageArena: return CGPoint(x: 1600, y: 380)
        case .barrelArena: return CGPoint(x: 2000, y: 420)
        case .raceTrack: return CGPoint(x: 2300, y: 560)
        case .wildMeadow: return CGPoint(x: 1900, y: 1500)
        case .beach: return CGPoint(x: 3200, y: 400)
        case .forest: return CGPoint(x: 3400, y: 1400)
        case .orchard: return CGPoint(x: 1100, y: 780)
        case .gardenPlots: return CGPoint(x: 720, y: 720)
        case .well: return CGPoint(x: 880, y: 900)
        }
    }

    var radius: CGFloat {
        switch self {
        case .townPlaza, .pasture, .wildMeadow, .beach, .forest, .orchard: return 140
        case .barn, .house, .gardenPlots: return 100
        default: return 70
        }
    }

    /// Resource gatherable at this hub (P21).
    var gatherResourceId: String? {
        switch self {
        case .forest: return "wood"
        case .beach: return "shell"
        case .orchard: return "apple"
        case .wildMeadow: return "herb"
        case .gardenPlots: return "mushroom"
        default: return nil
        }
    }

    var isShop: Bool {
        switch self {
        case .maryTreats, .garyTack, .rayBoutique, .markEquipment, .frankGarden, .rosaHorses, .juanBreeding:
            return true
        default: return false
        }
    }

    var isShow: Bool {
        switch self {
        case .jumpArena, .dressageArena, .barrelArena, .raceTrack: return true
        default: return false
        }
    }
}

enum ShowKind: String, CaseIterable, Codable {
    case jumping, dressage, barrel, racing
    var label: String { rawValue.capitalized }
    var place: WorldPlace {
        switch self {
        case .jumping: return .jumpArena
        case .dressage: return .dressageArena
        case .barrel: return .barrelArena
        case .racing: return .raceTrack
        }
    }
}
