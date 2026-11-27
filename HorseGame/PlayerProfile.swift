import Foundation

enum PlayerGender: String, Codable, CaseIterable {
    case female
    case male
}

enum SkinTone: String, Codable, CaseIterable {
    case light
    case medium
    case dark
}

enum HairColor: String, Codable, CaseIterable {
    case brown
    case black
    case blonde
    case auburn
    case gray
}

enum MorganCoat: String, Codable, CaseIterable {
    case tan
    case black
    case brown
    case white
    case bay
    case chestnut
    case palomino
}

struct PlayerProfile: Codable, Equatable {
    var playerName: String
    var horseName: String
    var farmName: String
    var gender: PlayerGender
    var skin: SkinTone
    var hair: HairColor
    var coat: MorganCoat
    var coins: Int
    var xp: Int
    var look: PlayerLook

    static let defaults = PlayerProfile(
        playerName: "Rider",
        horseName: "Morgan",
        farmName: "Emerald Pasture",
        gender: .female,
        skin: .light,
        hair: .brown,
        coat: .bay,
        coins: 0,
        xp: 0,
        look: .default
    )

    private static let storageKey = "horse_game.profile.v1"

    static func load() -> PlayerProfile? {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return nil }
        return try? JSONDecoder().decode(PlayerProfile.self, from: data)
    }

    func save() {
        var copy = self
        copy.playerName = Self.clampName(playerName, fallback: "Rider")
        copy.horseName = Self.clampName(horseName, fallback: "Morgan")
        copy.farmName = Self.clampName(farmName, fallback: "Emerald Pasture", max: 24)
        copy.look.gender = copy.gender
        copy.look.skin = copy.skin
        copy.look.hairColor = copy.hair
        if let data = try? JSONEncoder().encode(copy) {
            UserDefaults.standard.set(data, forKey: Self.storageKey)
        }
    }

    static func clampName(_ raw: String, fallback: String, max: Int = 18) -> String {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty { return fallback }
        return String(trimmed.prefix(max))
    }
}
