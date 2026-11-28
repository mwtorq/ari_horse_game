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

    static func starter(name: String, coat: MorganCoat, sex: String = "mare") -> HorseRecord {
        HorseRecord(
            id: "starter",
            name: name,
            coat: coat,
            breed: "morgan",
            sex: sex,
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
    var activeQuests: [QuestState]
    var hayHeld: Int
    var grainHeld: Int
    var lastPlayedAt: TimeInterval

    static let stallCount = 5
    static let feedCap = 5
    private static let key = "horse_game.save.v2"
    private static let indexKey = "horse_game.save.index.v1"

    enum CodingKeys: String, CodingKey {
        case profileId, playerName, farmName, look, introDone, weathered, lawnHeight
        case coins, xp, level, inventory, horses, activeHorseId, ownedOutfits, ownedTack
        case outfitId, upgrades, explored, clock, plots, counters, questsDone, activeQuests
        case hayHeld, grainHeld, lastPlayedAt
    }

    init(
        profileId: String, playerName: String, farmName: String, look: PlayerLook, introDone: Bool,
        weathered: Double, lawnHeight: Double, coins: Int, xp: Int, level: Int,
        inventory: [InventoryItem], horses: [HorseRecord], activeHorseId: String,
        ownedOutfits: [String], ownedTack: [String], outfitId: String, upgrades: [String],
        explored: [String], clock: DayClock, plots: [CropPlot], counters: [String: Int],
        questsDone: [String], activeQuests: [QuestState], hayHeld: Int, grainHeld: Int,
        lastPlayedAt: TimeInterval = Date().timeIntervalSince1970
    ) {
        self.profileId = profileId; self.playerName = playerName; self.farmName = farmName
        self.look = look; self.introDone = introDone; self.weathered = weathered
        self.lawnHeight = lawnHeight; self.coins = coins; self.xp = xp; self.level = level
        self.inventory = inventory; self.horses = horses; self.activeHorseId = activeHorseId
        self.ownedOutfits = ownedOutfits; self.ownedTack = ownedTack; self.outfitId = outfitId
        self.upgrades = upgrades; self.explored = explored; self.clock = clock; self.plots = plots
        self.counters = counters; self.questsDone = questsDone; self.activeQuests = activeQuests
        self.hayHeld = hayHeld; self.grainHeld = grainHeld; self.lastPlayedAt = lastPlayedAt
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        profileId = try c.decodeIfPresent(String.self, forKey: .profileId) ?? UUID().uuidString
        playerName = try c.decode(String.self, forKey: .playerName)
        farmName = try c.decode(String.self, forKey: .farmName)
        look = try c.decode(PlayerLook.self, forKey: .look)
        introDone = try c.decodeIfPresent(Bool.self, forKey: .introDone) ?? true
        weathered = try c.decodeIfPresent(Double.self, forKey: .weathered) ?? 1
        lawnHeight = try c.decodeIfPresent(Double.self, forKey: .lawnHeight) ?? 0.85
        coins = try c.decodeIfPresent(Int.self, forKey: .coins) ?? 0
        xp = try c.decodeIfPresent(Int.self, forKey: .xp) ?? 0
        level = try c.decodeIfPresent(Int.self, forKey: .level) ?? 1
        inventory = try c.decodeIfPresent([InventoryItem].self, forKey: .inventory) ?? []
        horses = try c.decode([HorseRecord].self, forKey: .horses)
        activeHorseId = try c.decode(String.self, forKey: .activeHorseId)
        ownedOutfits = try c.decodeIfPresent([String].self, forKey: .ownedOutfits) ?? []
        ownedTack = try c.decodeIfPresent([String].self, forKey: .ownedTack) ?? []
        outfitId = try c.decodeIfPresent(String.self, forKey: .outfitId) ?? "outfit_starter"
        upgrades = try c.decodeIfPresent([String].self, forKey: .upgrades) ?? []
        explored = try c.decodeIfPresent([String].self, forKey: .explored) ?? []
        clock = try c.decodeIfPresent(DayClock.self, forKey: .clock) ?? .fresh(startHour: 7)
        plots = try c.decodeIfPresent([CropPlot].self, forKey: .plots)
            ?? (0..<8).map { _ in CropPlot(seedId: nil, grown: 0, watered: false) }
        counters = try c.decodeIfPresent([String: Int].self, forKey: .counters) ?? [:]
        questsDone = try c.decodeIfPresent([String].self, forKey: .questsDone) ?? []
        hayHeld = try c.decodeIfPresent(Int.self, forKey: .hayHeld) ?? 2
        grainHeld = try c.decodeIfPresent(Int.self, forKey: .grainHeld) ?? 2
        lastPlayedAt = try c.decodeIfPresent(TimeInterval.self, forKey: .lastPlayedAt) ?? Date().timeIntervalSince1970
        let day = clock.dayIndex
        activeQuests = try c.decodeIfPresent([QuestState].self, forKey: .activeQuests)
            ?? QuestSystem.issueTrailTasks(day: day, counters: counters)
    }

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
    var hasTrailer: Bool { upgrades.contains("horse_trailer") || inventory.contains { $0.id == "horse_trailer" && $0.qty > 0 } }
    var hasPracticeJumps: Bool { upgrades.contains("practice_jumps") || inventory.contains { $0.id == "practice_jumps" && $0.qty > 0 } }

    static func newGame(
        playerName: String,
        horseName: String,
        farmName: String,
        look: PlayerLook,
        coat: MorganCoat,
        tack: AppearanceCatalog.Tack,
        horseSex: String = "mare",
        skipStory: Bool = false
    ) -> GameSave {
        let sex = ["mare", "stallion", "gelding"].contains(horseSex) ? horseSex : "mare"
        let horse = HorseRecord.starter(
            name: PlayerProfile.clampName(horseName, fallback: "Morgan"),
            coat: coat,
            sex: sex
        )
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
            introDone: skipStory,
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
            activeQuests: QuestSystem.issueTrailTasks(day: 1, counters: [:]),
            hayHeld: 2,
            grainHeld: 2,
            lastPlayedAt: Date().timeIntervalSince1970
        )
    }

    static func load() -> GameSave? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(GameSave.self, from: data)
    }

    static func load(id: String) -> GameSave? {
        guard let data = UserDefaults.standard.data(forKey: "\(key).\(id)") else { return nil }
        return try? JSONDecoder().decode(GameSave.self, from: data)
    }

    static func listProfiles() -> [(id: String, name: String, farm: String, level: Int, lastPlayed: TimeInterval)] {
        let ids = UserDefaults.standard.stringArray(forKey: indexKey) ?? []
        return ids.compactMap { id -> (id: String, name: String, farm: String, level: Int, lastPlayed: TimeInterval)? in
            guard let s = load(id: id) else { return nil }
            return (id, s.playerName, s.farmName, s.level, s.lastPlayedAt)
        }
        .sorted { $0.lastPlayed > $1.lastPlayed }
    }

    static func deleteProfile(id: String) {
        UserDefaults.standard.removeObject(forKey: "\(key).\(id)")
        var ids = UserDefaults.standard.stringArray(forKey: indexKey) ?? []
        ids.removeAll { $0 == id }
        UserDefaults.standard.set(ids, forKey: indexKey)
        if load()?.profileId == id {
            UserDefaults.standard.removeObject(forKey: key)
        }
    }

    mutating func selectHorse(_ id: String) -> String {
        guard let h = horses.first(where: { $0.id == id && $0.owned }) else { return "Not owned" }
        activeHorseId = id
        return "Selected \(h.name)"
    }

    mutating func equipOutfit(_ id: String) -> String {
        guard ownedOutfits.contains(id) else { return "Not owned" }
        outfitId = id
        switch id {
        case "outfit_puffer": look.shirt = .navyQuilt
        case "outfit_show": look.shirt = .showJacket
        case "outfit_meadow": look.shirt = .meadowTee
        case "outfit_rearing": look.shirt = .rearingTee
        case "outfit_starter": look.shirt = .redPlaid
        default: break
        }
        return "Wearing \(id)"
    }

    mutating func equipTack(_ id: String) -> String {
        guard ownedTack.contains(id) else { return "Not owned" }
        if let i = horses.firstIndex(where: { $0.id == activeHorseId }) {
            horses[i].tackId = id
        }
        return "Tacked \(id)"
    }

    mutating func touchPlayed() {
        lastPlayedAt = Date().timeIntervalSince1970
    }

    func save() {
        var copy = self
        copy.lastPlayedAt = Date().timeIntervalSince1970
        if let data = try? JSONEncoder().encode(copy) {
            UserDefaults.standard.set(data, forKey: Self.key)
            UserDefaults.standard.set(data, forKey: "\(Self.key).\(profileId)")
            var ids = UserDefaults.standard.stringArray(forKey: Self.indexKey) ?? []
            if !ids.contains(profileId) { ids.append(profileId) }
            UserDefaults.standard.set(ids, forKey: Self.indexKey)
        }
    }

    mutating func bump(_ key: String, by: Int = 1) {
        counters[key, default: 0] += by
    }

    @discardableResult
    mutating func addXP(_ amount: Int) -> Bool {
        var leveled = false
        xp += amount
        while xp >= Self.xpForLevel(level) && level < 50 {
            xp -= Self.xpForLevel(level)
            level += 1
            leveled = true
            coins += 10 + level * 2
        }
        return leveled
    }

    static func xpForLevel(_ level: Int) -> Int {
        60 + level * level * 24 + level * 40
    }

    mutating func discover(_ place: WorldPlace) {
        if !explored.contains(place.rawValue) {
            explored.append(place.rawValue)
            bump("visit_\(place.rawValue)")
            addXP(5)
            syncQuests()
        }
    }

    func canFastTravel(to place: WorldPlace) -> Bool {
        if explored.contains(place.rawValue) { return true }
        // Trailer unlocks far show grounds + beach without prior walk-discovery
        if hasTrailer {
            switch place {
            case .raceTrack, .barrelArena, .beach, .jumpArena, .dressageArena:
                return true
            default: break
            }
        }
        return false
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
        syncQuests()
        save()
        return "Fed \(h.name)"
    }

    mutating func careWater() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        var boost = 45.0
        if let idx = inventory.firstIndex(where: { $0.id == "water_bucket" && $0.qty > 0 }) {
            inventory[idx].qty -= 1
            if inventory[idx].qty <= 0 { inventory.remove(at: idx) }
            boost = 60
        }
        h.needs.thirst = min(100, h.needs.thirst + boost)
        replaceHorse(h)
        bump("water")
        addXP(1)
        syncQuests()
        save()
        return boost > 45 ? "Watered \(h.name) (bucket)" : "Watered \(h.name)"
    }

    mutating func careBrush() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        h.needs.cleanliness = min(100, h.needs.cleanliness + 30)
        h.needs.happiness = min(100, h.needs.happiness + 10)
        h.bonded = min(100, h.bonded + 2)
        replaceHorse(h)
        bump("brush")
        addXP(2)
        syncQuests()
        save()
        return "Brushed \(h.name)"
    }

    mutating func careWash() -> String {
        guard var h = activeOwnedHorse() else { return "No horse" }
        h.needs.cleanliness = min(100, h.needs.cleanliness + 50)
        replaceHorse(h)
        bump("wash")
        addXP(3)
        syncQuests()
        save()
        return "Washed \(h.name)"
    }

    mutating func syncQuests() {
        QuestSystem.mergeNPC(into: &activeQuests, level: level, counters: counters, done: questsDone, explored: explored)
        claimFinishedQuests()
    }

    mutating func talkToNPC(at place: WorldPlace) -> String? {
        guard let d = QuestSystem.dialogue(for: place) else { return nil }
        bump("talk_npc")
        bump(d.talkKey)
        syncQuests()
        return "\(d.name): \(d.line)"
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

    /// Skip to next morning (house bed) — advances clock without real wait (P04).
    mutating func sleepUntilMorning() -> String {
        let beforeDay = clock.dayIndex
        let hoursRest: Double
        if clock.hour < 7 {
            hoursRest = max(1, 7 - clock.hour)
            clock.hour = 7
            clock.realAccum = 0
        } else {
            hoursRest = max(1, 24 - clock.hour + 7)
            clock.dayIndex += 1
            clock.hour = 7
            clock.realAccum = 0
        }
        for i in horses.indices where horses[i].owned {
            horses[i].needs.tick(hours: hoursRest * 0.35, autoCare: autoCare)
            horses[i].needs.energy = min(100, horses[i].needs.energy + 35)
        }
        lawnHeight = min(1.0, lawnHeight + 0.2)
        if clock.dayIndex != beforeDay {
            let trail = QuestSystem.issueTrailTasks(day: clock.dayIndex, counters: counters)
            let keepNPC = activeQuests.filter { $0.kind == "npc" && !$0.done }
            activeQuests = trail + keepNPC
        }
        syncQuests()
        save()
        return "Slept — Day \(clock.dayIndex) morning"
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
        let beforeDay = clock.dayIndex
        let before = clock.hour
        clock.advance(realDelta: realDelta)
        var hours = clock.hour - before
        if hours < 0 { hours += 24 }
        if hours > 0 {
            for i in horses.indices where horses[i].owned {
                horses[i].needs.tick(hours: hours, autoCare: autoCare)
                // Turned out horses regain happiness / energy
                if horses[i].stallIndex == nil {
                    horses[i].needs.happiness = min(100, horses[i].needs.happiness + 2 * hours)
                    horses[i].needs.energy = min(100, horses[i].needs.energy + 3 * hours)
                }
            }
            if clock.hour < before { lawnHeight = min(1.0, lawnHeight + 0.25) }
            // Crop growth (game hours)
            for i in plots.indices where plots[i].seedId != nil {
                let rate = plots[i].watered ? 1.5 : 1.0
                plots[i].grown = min(1, plots[i].grown + hours * 0.08 * rate)
            }
            if autoCare {
                hayHeld = min(Self.feedCap, hayHeld + (hours > 2 ? 1 : 0))
                grainHeld = min(Self.feedCap, grainHeld + (hours > 2 ? 1 : 0))
            }
        }
        if clock.dayIndex != beforeDay {
            let trail = QuestSystem.issueTrailTasks(day: clock.dayIndex, counters: counters)
            let keepNPC = activeQuests.filter { $0.kind == "npc" && !$0.done }
            activeQuests = trail + keepNPC
        }
        QuestSystem.mergeNPC(into: &activeQuests, level: level, counters: counters, done: questsDone, explored: explored)
        claimFinishedQuests()
    }

    mutating func claimFinishedQuests() {
        for i in activeQuests.indices where activeQuests[i].done && !questsDone.contains(activeQuests[i].id) {
            let q = activeQuests[i]
            coins += q.rewardCoins
            addXP(q.rewardXp)
            questsDone.append(q.id)
        }
    }

    mutating func trackRide(meters: Double, gallopSeconds: Double, jumped: Bool) {
        if meters > 0 { bump("ride_m", by: Int(meters.rounded())) }
        if gallopSeconds > 0 { bump("gallop_s", by: max(1, Int(gallopSeconds.rounded()))) }
        if jumped { bump("jumps") }
        if meters > 0 || gallopSeconds > 0 || jumped { syncQuests() }
    }

    mutating func gatherResource(_ id: String) -> String {
        if let i = inventory.firstIndex(where: { $0.id == id }) {
            inventory[i].qty += 1
        } else {
            inventory.append(InventoryItem(id: id, qty: 1))
        }
        bump("gather")
        if id == "apple" { bump("apples") }
        if id == "wood" { bump("gather_wood") }
        if ["ruby", "sapphire", "emerald", "crystal"].contains(id) { bump("gather_gem") }
        addXP(2)
        coins += 1
        syncQuests()
        return "Gathered \(id.replacingOccurrences(of: "_", with: " "))"
    }

    /// Chance gem after wood gather in forest (P21).
    mutating func gatherAtPlace(_ place: WorldPlace) -> String {
        guard let base = place.gatherResourceId else { return "Nothing to gather" }
        var parts: [String] = []
        // Inline gather without double sync
        if let i = inventory.firstIndex(where: { $0.id == base }) {
            inventory[i].qty += 1
        } else {
            inventory.append(InventoryItem(id: base, qty: 1))
        }
        bump("gather")
        if base == "apple" { bump("apples") }
        if base == "wood" { bump("gather_wood") }
        parts.append(base)
        let gemChance = place == .forest ? 5 : place == .beach ? 8 : 0
        if gemChance > 0, Int.random(in: 0..<gemChance) == 0 {
            let gem = place == .beach ? "crystal" : ["ruby", "sapphire", "emerald", "crystal"].randomElement()!
            if let i = inventory.firstIndex(where: { $0.id == gem }) {
                inventory[i].qty += 1
            } else {
                inventory.append(InventoryItem(id: gem, qty: 1))
            }
            bump("gather")
            bump("gather_gem")
            parts.append(gem)
        }
        addXP(2 * parts.count)
        coins += parts.count
        syncQuests()
        return "Gathered " + parts.joined(separator: " · ")
    }

    mutating func plantSeed(plotIndex: Int, seedId: String) -> String {
        guard plots.indices.contains(plotIndex) else { return "Bad plot" }
        guard plots[plotIndex].seedId == nil else { return "Plot occupied" }
        guard let inv = inventory.firstIndex(where: { $0.id == seedId && $0.qty > 0 }) else {
            return "Buy seeds at Frank’s"
        }
        inventory[inv].qty -= 1
        if inventory[inv].qty <= 0 { inventory.remove(at: inv) }
        plots[plotIndex] = CropPlot(seedId: seedId, grown: 0, watered: false)
        bump("plant")
        syncQuests()
        return "Planted \(seedId)"
    }

    mutating func waterPlot(_ plotIndex: Int) -> String {
        guard plots.indices.contains(plotIndex), plots[plotIndex].seedId != nil else { return "Nothing to water" }
        plots[plotIndex].watered = true
        bump("plot_water")
        return "Watered plot \(plotIndex + 1)"
    }

    mutating func harvestPlot(_ plotIndex: Int) -> String {
        guard plots.indices.contains(plotIndex), let seed = plots[plotIndex].seedId, plots[plotIndex].grown >= 1 else {
            return "Not ready"
        }
        let crop = seed.replacingOccurrences(of: "seed_", with: "crop_")
        let bonus = inventory.contains { $0.id == "rake" && $0.qty > 0 } ? 1 : 0
        let qty = 1 + bonus
        if let i = inventory.firstIndex(where: { $0.id == crop }) {
            inventory[i].qty += qty
        } else {
            inventory.append(InventoryItem(id: crop, qty: qty))
        }
        plots[plotIndex] = CropPlot(seedId: nil, grown: 0, watered: false)
        bump("harvest")
        addXP(6 + bonus * 2)
        coins += 8 + bonus * 4
        syncQuests()
        return bonus > 0 ? "Harvested \(crop) ×\(qty) (rake)" : "Harvested \(crop)"
    }

    mutating func turnoutActive() -> String {
        guard var h = horses.first(where: { $0.id == activeHorseId && $0.owned }) else { return "No horse" }
        h.stallIndex = nil
        h.needs.happiness = min(100, h.needs.happiness + 15)
        if let i = horses.firstIndex(where: { $0.id == h.id }) { horses[i] = h }
        bump("pasture")
        addXP(3)
        syncQuests()
        return "\(h.name) turned out to pasture"
    }

    mutating func sellToNPC(itemId: String, shop: String) -> String {
        let sellable = ShopCatalog.buyers[shop] ?? []
        guard sellable.contains(itemId) else { return "They won’t buy that" }
        guard let idx = inventory.firstIndex(where: { $0.id == itemId && $0.qty > 0 }) else { return "None in pack" }
        let price = ShopCatalog.sellPrice(for: itemId)
        inventory[idx].qty -= 1
        if inventory[idx].qty <= 0 { inventory.remove(at: idx) }
        coins += price
        bump("buy_any")
        return "Sold \(itemId) for \(price)c"
    }

    mutating func stallActiveFromPasture() -> String {
        guard var h = horses.first(where: { $0.id == activeHorseId && $0.owned }) else { return "No horse" }
        if h.stallIndex != nil { return "\(h.name) already stalled" }
        guard let stall = (0..<Self.stallCount).first(where: { s in !horses.contains { $0.stallIndex == s && $0.owned } }) else {
            return "No free stall"
        }
        h.stallIndex = stall
        if let i = horses.firstIndex(where: { $0.id == h.id }) { horses[i] = h }
        return "\(h.name) back in stall \(stall + 1)"
    }

    mutating func buyRosaHorse(tier: Int = 1) -> String {
        let price = tier >= 3 ? 520 : tier == 2 ? 380 : 275
        let needLevel = tier >= 3 ? 5 : tier == 2 ? 3 : 1
        if level < needLevel { return "Need level \(needLevel) for tier \(tier)" }
        if coins < price { return "Need \(price) coins" }
        guard let stall = (0..<Self.stallCount).first(where: { s in !horses.contains { $0.stallIndex == s && $0.owned } }) else {
            return "No free stall"
        }
        coins -= price
        var h = HorseRecord.starter(name: "Market\(stall + 1)", coat: MorganCoat.allCases.randomElement() ?? .bay)
        h.id = "mkt_\(UUID().uuidString.prefix(6))"
        h.stallIndex = stall
        h.tier = max(1, min(3, tier))
        h.bonded = tier >= 2 ? 55 : 45
        horses.append(h)
        bump("buy_any")
        addXP(15 + tier * 8)
        return "Bought tier-\(h.tier) \(h.name) for \(price)c → stall \(stall + 1)"
    }

    mutating func renameActiveHorse(_ name: String) -> String {
        let n = PlayerProfile.clampName(name, fallback: "Morgan")
        guard let i = horses.firstIndex(where: { $0.id == activeHorseId && $0.owned }) else { return "No horse" }
        horses[i].name = n
        return "Renamed to \(n)"
    }

    mutating func renameProfile(player: String?, farm: String?) -> String {
        if let player { playerName = PlayerProfile.clampName(player, fallback: playerName) }
        if let farm { farmName = PlayerProfile.clampName(farm, fallback: farmName, max: 24) }
        save()
        return "\(playerName) @ \(farmName)"
    }

    mutating func useInventoryItem(_ id: String) -> String {
        guard let idx = inventory.firstIndex(where: { $0.id == id && $0.qty > 0 }) else { return "None left" }
        inventory[idx].qty -= 1
        if inventory[idx].qty <= 0 { inventory.remove(at: idx) }
        switch id {
        case "horse_treat", "carrot", "power_grain":
            guard var h = activeOwnedHorse() else { return "No horse" }
            h.needs.hunger = min(100, h.needs.hunger + (id == "power_grain" ? 45 : 20))
            h.needs.happiness = min(100, h.needs.happiness + 12)
            h.bonded = min(100, h.bonded + 3)
            replaceHorse(h)
            bump("feed")
            syncQuests()
            return "Gave \(id.replacingOccurrences(of: "_", with: " "))"
        case "apple_snack":
            addXP(2)
            return "Snack — refreshed"
        case "nutrients":
            for i in plots.indices where plots[i].seedId != nil {
                plots[i].grown = min(1, plots[i].grown + 0.25)
            }
            return "Plots boosted"
        default:
            return "Used \(id)"
        }
    }

    mutating func breedBasic() -> String {
        let owned = horses.filter { $0.owned }
        guard owned.count >= 2 else { return "Need 2 owned horses" }
        if level < 3 { return "Need level 3" }
        if coins < 120 { return "Need 120 coins" }
        guard let stall = (0..<Self.stallCount).first(where: { s in !horses.contains { $0.stallIndex == s && $0.owned } }) else {
            return "No free stall"
        }
        coins -= 120
        let coatA = owned[0].coat
        let coatB = owned[1].coat
        let foalCoat = Bool.random() ? coatA : coatB
        var foal = HorseRecord.starter(name: "Foal", coat: foalCoat)
        foal.id = "foal_\(UUID().uuidString.prefix(6))"
        foal.stallIndex = stall
        foal.tier = 1
        foal.bonded = 20
        foal.needs = HorseNeeds(hunger: 80, thirst: 80, cleanliness: 80, energy: 70, happiness: 85)
        horses.append(foal)
        bump("breed")
        addXP(30)
        return "Foal (\(foalCoat.rawValue)) → stall \(stall + 1)"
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
    static let buyers: [String: [String]] = [
        "plant": ["crop_clover", "crop_carrot", "crop_wheat", "crop_strawberry", "crop_sunflower", "crop_rose", "herb"],
        "equipment": ["wood", "cut_grass", "crystal", "ruby", "sapphire", "emerald"],
        "treat": ["mushroom", "apple", "crop_carrot", "herb"],
        "tack": ["shell", "crystal", "ruby", "ribbon"],
        "clothes": ["shell", "ribbon"],
        "horse_market": [],
        "breeder": []
    ]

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
        ShopItemDef(id: "outfit_meadow", name: "Meadow Tee", price: 35, shop: "clothes", kind: "outfit", desc: "Everyday ranch tee", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "outfit_rearing", name: "Rearing Tee", price: 40, shop: "clothes", kind: "outfit", desc: "Soft cream tee", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "western_brown", name: "Western Brown", price: 90, shop: "tack", kind: "tack", desc: "Ranch western set", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "english_brown", name: "English Brown", price: 90, shop: "tack", kind: "tack", desc: "Classic English", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "lawn_mower", name: "Push Mower", price: 10, shop: "equipment", kind: "tool", desc: "Cut ranch grass", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "auto_care", name: "Barn Auto-Care", price: 225, shop: "equipment", kind: "upgrade", desc: "Auto feed/water stalls", level: 3, effect: "upgrade_autocare", sell: nil),
        ShopItemDef(id: "barn_paint", name: "Barn Paint", price: 60, shop: "equipment", kind: "upgrade", desc: "Restore Nina’s barn", level: 1, effect: "upgrade_paint", sell: nil),
        ShopItemDef(id: "practice_jumps", name: "Practice Jumps", price: 90, shop: "equipment", kind: "upgrade", desc: "Home arena jumps", level: 1, effect: "upgrade_jumps", sell: nil),
        ShopItemDef(id: "horse_trailer", name: "Horse Trailer", price: 650, shop: "equipment", kind: "upgrade", desc: "Far show grounds", level: 7, effect: "upgrade_trailer", sell: nil),
        ShopItemDef(id: "seed_clover", name: "Clover Seeds", price: 8, shop: "plant", kind: "seed", desc: "Fast crop", level: 1, effect: nil, sell: 18),
        ShopItemDef(id: "seed_carrot", name: "Carrot Seeds", price: 10, shop: "plant", kind: "seed", desc: "Feed or sell", level: 1, effect: nil, sell: 22),
        ShopItemDef(id: "seed_wheat", name: "Wheat Seeds", price: 12, shop: "plant", kind: "seed", desc: "Staple crop", level: 1, effect: nil, sell: 20),
        ShopItemDef(id: "seed_strawberry", name: "Strawberry Seeds", price: 16, shop: "plant", kind: "seed", desc: "Sweet sell", level: 2, effect: nil, sell: 28),
        ShopItemDef(id: "seed_sunflower", name: "Sunflower Seeds", price: 14, shop: "plant", kind: "seed", desc: "Tall crop", level: 2, effect: nil, sell: 24),
        ShopItemDef(id: "seed_rose", name: "Rose Seeds", price: 18, shop: "plant", kind: "seed", desc: "Showy flowers", level: 3, effect: nil, sell: 30),
        ShopItemDef(id: "rake", name: "Rake", price: 22, shop: "plant", kind: "tool", desc: "+1 harvest", level: 1, effect: nil, sell: nil),
        ShopItemDef(id: "nutrients", name: "Nutrients", price: 12, shop: "plant", kind: "boost", desc: "Faster growth", level: 1, effect: nil, sell: nil),
    ]

    static func forShop(_ shop: String) -> [ShopItemDef] {
        items.filter { $0.shop == shop }
    }

    static func sellPrice(for itemId: String) -> Int {
        if let p = items.first(where: { $0.id == itemId })?.sell { return p }
        if let p = items.first(where: { $0.id == itemId.replacingOccurrences(of: "crop_", with: "seed_") })?.sell {
            return p
        }
        switch itemId {
        case "wood": return 4
        case "herb", "mushroom": return 6
        case "shell": return 8
        case "apple": return 3
        case "cut_grass": return 2
        case "ruby", "sapphire", "emerald": return 40
        case "crystal": return 25
        case "ribbon": return 15
        case "crop_clover": return 18
        case "crop_carrot": return 22
        case "crop_wheat": return 20
        case "crop_strawberry": return 28
        case "crop_sunflower": return 24
        case "crop_rose": return 30
        default: return 5
        }
    }
}
