import SpriteKit
import SwiftUI

/// Full unlocked catalog from project prefs (creator + outfit/tack options).
enum AppearanceCatalog {
    enum Shirt: String, CaseIterable, Codable, Hashable {
        case redPlaid, bluePlaid, rearingTee, horseSweater, navyQuilt, showJacket, meadowTee
        var label: String {
            switch self {
            case .redPlaid: return "Red plaid"
            case .bluePlaid: return "Blue plaid"
            case .rearingTee: return "Rearing tee"
            case .horseSweater: return "Horse sweater"
            case .navyQuilt: return "Navy quilted"
            case .showJacket: return "Show jacket"
            case .meadowTee: return "Meadow tee"
            }
        }
        var color: SKColor {
            switch self {
            case .redPlaid: return Theme.shirtRedPlaid
            case .bluePlaid: return SKColor(red: 0.22, green: 0.38, blue: 0.72, alpha: 1)
            case .rearingTee: return SKColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 1)
            case .horseSweater: return SKColor(red: 0.72, green: 0.58, blue: 0.42, alpha: 1)
            case .navyQuilt: return SKColor(red: 0.16, green: 0.24, blue: 0.42, alpha: 1)
            case .showJacket: return SKColor(red: 0.12, green: 0.18, blue: 0.28, alpha: 1)
            case .meadowTee: return SKColor(red: 0.32, green: 0.58, blue: 0.42, alpha: 1)
            }
        }
    }

    enum Pants: String, CaseIterable, Codable, Hashable {
        case westernJeans, englishJods, jeanShorts, showBreeches, workKhaki
        var label: String {
            switch self {
            case .westernJeans: return "Western jeans"
            case .englishJods: return "English jods"
            case .jeanShorts: return "Jean shorts"
            case .showBreeches: return "Show breeches"
            case .workKhaki: return "Work khaki"
            }
        }
        var color: SKColor {
            switch self {
            case .westernJeans: return SKColor(red: 0.22, green: 0.32, blue: 0.52, alpha: 1)
            case .englishJods: return Theme.pantsJods
            case .jeanShorts: return SKColor(red: 0.35, green: 0.48, blue: 0.72, alpha: 1)
            case .showBreeches: return SKColor(red: 0.88, green: 0.86, blue: 0.80, alpha: 1)
            case .workKhaki: return SKColor(red: 0.55, green: 0.48, blue: 0.32, alpha: 1)
            }
        }
    }

    enum Shoes: String, CaseIterable, Codable, Hashable {
        case englishBoots, westernBoots, paddockBoots
        var label: String {
            switch self {
            case .englishBoots: return "English boots"
            case .westernBoots: return "Western boots"
            case .paddockBoots: return "Paddock boots"
            }
        }
    }

    enum GirlHair: String, CaseIterable, Codable, Hashable {
        case long, bob, wavyLong, wavyBob, braid, pigtails, ponytail, bun
        var label: String { rawValue }
    }

    enum BoyHair: String, CaseIterable, Codable, Hashable {
        case prettyShort, shortPonytail
        var label: String {
            switch self {
            case .prettyShort: return "Short"
            case .shortPonytail: return "Short ponytail"
            }
        }
    }

    enum Tack: String, CaseIterable, Codable, Hashable {
        case western, english
        var label: String { rawValue.capitalized }
    }
}

struct PlayerLook: Codable, Equatable, Hashable {
    var gender: PlayerGender
    var skin: SkinTone
    var hairColor: HairColor
    var girlHair: AppearanceCatalog.GirlHair
    var boyHair: AppearanceCatalog.BoyHair
    var shirt: AppearanceCatalog.Shirt
    var pants: AppearanceCatalog.Pants
    var shoes: AppearanceCatalog.Shoes

    static let `default` = PlayerLook(
        gender: .female,
        skin: .light,
        hairColor: .brown,
        girlHair: .ponytail,
        boyHair: .prettyShort,
        shirt: .redPlaid,
        pants: .englishJods,
        shoes: .englishBoots
    )
}
