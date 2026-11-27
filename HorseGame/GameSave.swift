import CoreGraphics
import Foundation

struct HorseNeeds: Codable, Equatable {
    var hunger: Double
    var thirst: Double
    var cleanliness: Double
    var energy: Double
    var happiness: Double

    static let fresh = HorseNeeds(hunger: 70, thirst: 70, cleanliness: 75, energy: 85, happiness: 70)

    mutating func tick(hours: Double, autoCare: Bool) {
        let mul = autoCare ? 0.35 : 1.0
        hunger = max(0, hunger - 4 * hours * mul)
        thirst = max(0, thirst - 5 * hours * mul)
        cleanliness = max(0, cleanliness - 2 * hours)
        energy = max(0, min(100, energy - 1.5 * hours))
        happiness = max(0, happiness - 1.2 * hours * (hunger < 30 || thirst < 30 ? 2 : 1))
    }
}

struct HorseRecord: Codable, Equatable, Identifiable {
    var id: String
    var name: String
    var coat: MorganCoat
    var breed: String
    var sex: String
    var needs: HorseNeeds
    var stallIndex: Int?
    var owned: Bool
    var wild: Bool
    var bonded: Double
    var tier: Int
    var tackId: String?
    var homeX: Double?
    var homeY: Double?

    static func starter(name: String, coat: MorganCoat) -> HorseRecord {
        HorseRecord(
            id: "starter",
            name: name,
            coat: coat,
            breed: "morgan",
            sex: "mare",
            needs: .fresh,
            stallIndex: 0,
            owned: true,
            wild: false,
            bonded: 45,
            tier: 1,
            tackId: "english_brown",
            homeX: nil,
            homeY: nil
        )
    }

    static func wild(index: Int, at point: CGPoint) -> HorseRecord {
        let coats = MorganCoat.allCases
        return HorseRecord(
            id: "wild_\(index)",
            name: ["Maple", "Storm", "Clover", "Pepper", "Ash"][index % 5],
            coat: coats[index % coats.count],
            breed: ["arabian", "quarter", "thoroughbred", "paint", "morgan"][index % 5],
            sex: index % 2 == 0 ? "mare" : "stallion",
            needs: HorseNeeds(hunger: 55, thirst: 55, cleanliness: 40, energy: 90, happiness: 50),
            stallIndex: nil,
            owned: false,
            wild: true,
            bonded: 0,
            tier: 1 + (index % 3),
            tackId: nil,
            homeX: point.x,
            homeY: point.y
        )
    }
}

struct InventoryItem: Codable, Equatable {
    var id: String
    var qty: Int
}

struct CropPlot: Codable, Equatable {
    var seedId: String?
    var grown: Double
    var watered: Bool
}

struct ShopItemDef: Equatable {
    let id: String
    let name: String
    let price: Int
    let shop: String?
    let kind: String
    let desc: String
    let level: Int
    let effect: String?
    let sell: Int?
}

/// Full A Horse Chapter save — target for 100% parity (B5).
struct GameSave: Codable, Equatable {
    var profileId: String
    var playerName: String
    var farmName: String
    var look: PlayerLook
    var introDone: Bool
    var weathered: Double
    var lawnHeight: Double
    var coins: Int
    var xp: Int
    var level: Int
    var inventory: [InventoryItem]
    var horses: [HorseRecord]
    var activeHorseId: String
    var ownedOutfits: [String]
    var ownedTack: [String]
    var outfitId: String
    var upgrades: [String]
    var explored: [String]
    var clock: DayClock
    var plots: [CropPlot]
    var counters: [String: Int]
    var questsDone: [String]
    var hayHeld: Int
    var grainHeld: Int

    static let stallCount = 5
    static let feedCap = 5
    private static let key = "horse_game.save.v2"

    var lookProfile: PlayerProfile {
        PlayerProfile(
            playerName: playerName,
            horseName: activeHorse?.name ?? "Morgan",
            farmName: farmName,
            gender: look.gender,
            skin: look.skin,
            hair: look.hairColor,
            coat: activeHorse?.coat ?? .bay,
            coins: coins,
            xp: xp,
            look: look
        )
    }

    var activeHorse: HorseRecord? {
        horses.first { $0.id == activeHorseId }
    }

    var autoCare: Bool { upgrades.contains("auto_care") }
    var hasMower: Bool { inventory.contains { $0.id == "lawn_mower" && $0.qty > 0 } || upgrades.contains("lawn_mower") }

    static func newGame(
        playerName: String,
        horseName: String,
        farmName: String,
        look: PlayerLook,
        coat: MorganCoat,
        tack: AppearanceCatalog.Tack
    ) -> GameSave {
        let horse = HorseRecord.starter(name: PlayerProfile.clampName(horseName, fallback: "Morgan"), coat: coat)
        let tackId = tack == .western ? "western_brown" : "english_brown"
        var h = horse
        h.tackId = tackId
        let wildSpots: [CGPoint] = [
            WorldPlace.wildMeadow.point,
            CGPoint(x: WorldPlace.wildMeadow.point.x + 120, y: WorldPlace.wildMeadow.point.y - 40),
            CGPoint(x: WorldPlace.wildMeadow.point.x - 90, y: WorldPlace.wildMeadow.point.y + 60),
            CGPoint(x: WorldPlace.forest.point.x - 80, y: WorldPlace.forest.point.y),
            CGPoint(x: WorldPlace.beach.point.x - 100, y: WorldPlace.beach.point.y + 40)
        ]
        var horses = [h]
        for (i, p) in wildSpots.enumerated() {
            horses.append(.wild(index: i, at: p))
        }
        return GameSave(
            profileId: UUID().uuidString,
            playerName: PlayerProfile.clampName(playerName, fallback: "Rider"),
            farmName: PlayerProfile.clampName(farmName, fallback: "Emerald Pasture", max: 24),
            look: look,
            introDone: false,
            weathered: 1,
            lawnHeight: 0.85,
            coins: 40,
            xp: 0,
            level: 1,
            inventory: [
                InventoryItem(id: "watering_can", qty: 1),
                InventoryItem(id: "water_bucket", qty: 2)
            ],
            horses: horses,
            activeHorseId: h.id,
            ownedOutfits: ["outfit_starter"],
            ownedTack: [tackId],
            outfitId: "outfit_starter",
            upgrades: [],
            explored: [WorldPlace.house.rawValue, WorldPlace.barn.rawValue, WorldPlace.pasture.rawValue],
            clock: .fresh(startHour: 7),
            plots: (0..<8).map { _ in CropPlot(seedId: nil, grown: 0, watered: false) },
            counters: [:],
            questsDone: [],
            hayHeld: 2,
            grainHeld: 2
        )
    }

    static func load() -> GameSave? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(GameSave.self, from: data)
    }

    func save() {
        if let data = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(data, forKey: Self.key)
        }
    }

    mutating func bump(_ key: String, by: Int = 1) {
        counters[key, default: 0] += by
    }

    mutating func addXP(_ amount: Int) {
        xp += amount
        while xp >= Self.xpForLevel(level) && level < 50 {
            xp -= Self.xpForLevel(level)
            level += 1
        }
    }

    static func xpForLevel(_ level: Int) -> Int {
        60 + level * level * 24 + level * 40
    }

    mutating func discover(_ place: WorldPlace) {
        if !explored.contains(place.rawValue) {
            explored.append(place.rawValue)
            addXP(5)
        }
    }

    func canFastTravel(to place: WorldPlace) -> Bool {
        explored.contains(place.rawValue)
    }

    mutating func careFeed() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        if grainHeld > 0 {
            grainHeld -= 1
            h.needs.hunger = min(100, h.needs.hunger + 35)
            h.needs.happiness = min(100, h.needs.happiness + 8)
        } else if hayHeld > 0 {
            hayHeld -= 1
            h.needs.hunger = min(100, h.needs.hunger + 25)
            h.needs.energy = min(100, h.needs.energy + 5)
        } else {
            return "No hay/grain (refill at barn loft / feed room, max \(Self.feedCap))"
        }
        replaceHorse(h)
        bump("feed")
        addXP(2)
        save()
        return "Fed \(h.name)"
    }

    mutating func careWater() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        h.needs.thirst = min(100, h.needs.thirst + 45)
        replaceHorse(h)
        bump("water")
        addXP(1)
        save()
        return "Watered \(h.name)"
    }

    mutating func careBrush() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        h.needs.cleanliness = min(100, h.needs.cleanliness + 30)
        h.needs.happiness = min(100, h.needs.happiness + 10)
        h.bonded = min(100, h.bonded + 2)
        replaceHorse(h)
        bump("brush")
        addXP(2)
        save()
        return "Brushed \(h.name)"
    }

    mutating func careWash() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        h.needs.cleanliness = min(100, h.needs.cleanliness + 50)
        replaceHorse(h)
        bump("wash")
        addXP(3)
        save()
        return "Washed \(h.name)"
    }

    mutating func refillBarnFeed() {
        hayHeld = min(Self.feedCap, hayHeld + 3)
        grainHeld = min(Self.feedCap, grainHeld + 3)
        save()
    }

    mutating func buyMower() -> String {
        if hasMower { return "Already own a mower" }
        if coins < 10 { return "Need 10 coins" }
        coins -= 10
        inventory.append(InventoryItem(id: "lawn_mower", qty: 1))
        bump("buy_any")
        save()
        return "Bought push mower"
    }

    mutating func buyAutoCare() -> String {
        if autoCare { return "Auto-care already installed" }
        if level < 3 { return "Need level 3" }
        if coins < 225 { return "Need 225 coins" }
        coins -= 225
        upgrades.append("auto_care")
        bump("buy_any")
        save()
        return "Barn auto-care installed"
    }

    mutating func mowLawn() -> String {
        guard hasMower else { return "Buy a mower at Mark’s (10 coins)" }
        lawnHeight = max(0.22, lawnHeight - 0.35)
        let cut = InventoryItem(id: "cut_grass", qty: 2)
        if let i = inventory.firstIndex(where: { $0.id == "cut_grass" }) {
            inventory[i].qty += 2
        } else {
            inventory.append(cut)
        }
        bump("clear")
        addXP(4)
        coins += 2
        save()
        return "Mowed lawn (+cut grass)"
    }

    mutating func tryTame(wildId: String) -> String {
        guard let idx = horses.firstIndex(where: { $0.id == wildId && $0.wild }) else { return "Gone" }
        var h = horses[idx]
        let scale = h.tier >= 3 ? 0.38 : h.tier == 2 ? 0.62 : 1.0
        h.bonded = min(100, h.bonded + 18 * scale)
        if h.bonded >= 80 {
            guard let stall = (0..<Self.stallCount).first(where: { s in !horses.contains { $0.stallIndex == s && $0.owned } }) else {
                horses[idx] = h
                save()
                return "\(h.name) trusts you — need a free stall"
            }
            h.owned = true
            h.wild = false
            h.stallIndex = stall
            h.needs = .fresh
            horses[idx] = h
            activeHorseId = h.id
            bump("tame")
            addXP(40)
            coins += 15
            save()
            return "Tamed \(h.name)! Stall \(stall + 1)"
        }
        horses[idx] = h
        save()
        return "\(h.name) trust \(Int(h.bonded))%"
    }

    mutating func advance(realDelta: TimeInterval) {
        let before = clock.hour
        clock.advance(realDelta: realDelta)
        var hours = clock.hour - before
        if hours < 0 { hours += 24 }
        if hours > 0 {
            for i in horses.indices where horses[i].owned {
                horses[i].needs.tick(hours: hours, autoCare: autoCare)
            }
            // Grass grows overnight-ish
            if clock.hour < before { lawnHeight = min(1.0, lawnHeight + 0.25) }
        }
    }

    private func activeOwnedHorse() -> HorseRecord? {
        horses.first { $0.id == activeHorseId && $0.owned }
    }

    private mutating func replaceHorse(_ h: HorseRecord) {
        if let i = horses.firstIndex(where: { $0.id == h.id }) {
            horses[i] = h
        }
    }
}

// Shop catalog (ported essentials from web shops.ts)
enum ShopCatalog {
    static let items: [ShopItemDef] = [
        ShopItemDef(id: "horse_treat", name: "Horse Treat", price: 6, shop: "treat", kind: "horse_food", desc: "Happiness + trust", level: 1, effect: "treat", sell: nil),
        ShopItemDef(id: "carrot", name: "Carrots", price: 4, shop: "treat", kind: "horse_food", desc: "Hunger +", level: 1, effect: "carrot", sell: nil),
        ShopItemDef(id: "power_grain", name: "Power Grain", price: 24, shop: "treat", kind: "horse_food", desc: "Boosted feed", level: 1, effect: "power_grain", sell: nil),
        ShopItemDef(id: "apple_snack", name: "Apple (you)", price: 5, shop: "treat", kind: "consumable", desc: "Stamina snack", level: 1, effect: "player_sprint", sell: nil),
        ShopItemDef(id: "english_jump", name: "Jumping Set", price: 120, shop: "tack", kind: "tack", desc: "Jumping +3", level: 2, effect: nil, sell: nil),
        ShopItemDef(id: "western_barrel", name: "Barrel Set", price: 140, shop: "tack", kind: "tack", desc: "Turn +3", level: 4, effect: nil, sell: nil),
        ShopItemDef(id: "brush_kit", name: "Deluxe Brush Kit", price: 35, shop: "tack", kind: "tool", desc: "Better brushing", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "outfit_puffer", name: "Navy Quilted Jacket", price: 60, shop: "clothes", kind: "outfit", desc: "Warm ranch wear", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "outfit_show", name: "Show Jacket", price: 120, shop: "clothes", kind: "outfit", desc: "+2 jump/dressage", level: 4, effect: nil, sell: nil),
        ShopItemDef(id: "lawn_mower", name: "Push Mower", price: 10, shop: "equipment", kind: "tool", desc: "Cut ranch grass", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "auto_care", name: "Barn Auto-Care", price: 225, shop: "equipment", kind: "upgrade", desc: "Auto feed/water stalls", level: 3, effect: "upgrade_autocare", sell: nil),
        ShopItemDef(id: "barn_paint", name: "Barn Paint", price: 60, shop: "equipment", kind: "upgrade", desc: "Restore Nina’s barn", level: 1, effect: "upgrade_paint", sell: nil),
        ShopItemDef(id: "practice_jumps", name: "Practice Jumps", price: 90, shop: "equipment", kind: "upgrade", desc: "Home arena jumps", level: 1, effect: "upgrade_jumps", sell: nil),
        ShopItemDef(id: "horse_trailer", name: "Horse Trailer", price: 650, shop: "equipment", kind: "upgrade", desc: "Far show grounds", level: 7, effect: "upgrade_trailer", sell: nil),
        ShopItemDef(id: "seed_clover", name: "Clover Seeds", price: 8, shop: "plant", kind: "seed", desc: "Fast crop", level: 1, effect: nil, sell: 18),
        ShopItemDef(id: "seed_carrot", name: "Carrot Seeds", price: 10, shop: "plant", kind: "seed", desc: "Feed or sell", level: 1, effect: nil, sell: 22),
        ShopItemDef(id: "rake", name: "Rake", price: 22, shop: "plant", kind: "tool", desc: "+1 harvest", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "nutrients", name: "Nutrients", price: 12, shop: "plant", kind: "boost", desc: "Faster growth", level: 1, effect: nil, sell: nil),
    ]

    static func forShop(_ shop: String) -> [ShopItemDef] {
        items.filter { $0.shop == shop }
    }
}
