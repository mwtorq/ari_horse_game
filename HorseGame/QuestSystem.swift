import Foundation

struct QuestObjective: Codable, Equatable {
    enum Kind: String, Codable { case count, visit, show }
    var kind: Kind
    var key: String
    var target: Int
}

struct QuestState: Codable, Equatable, Identifiable {
    var id: String
    var title: String
    var blurb: String
    var kind: String
    var objective: QuestObjective
    var base: Int
    var progress: Int
    var done: Bool
    var rewardCoins: Int
    var rewardXp: Int
    var day: Int

    var progressText: String {
        if done { return "✓ done" }
        return "\(progress)/\(objective.target)"
    }
}

enum QuestSystem {
    private struct TrailTemplate {
        let title: String
        let blurb: String
        let key: String
        let target: Int
        let coins: Int
        let xp: Int
    }

    private static let trailPool: [TrailTemplate] = [
        .init(title: "Morning Care", blurb: "Feed your horse.", key: "feed", target: 1, coins: 15, xp: 6),
        .init(title: "Fresh Water", blurb: "Water your horse.", key: "water", target: 1, coins: 15, xp: 6),
        .init(title: "Trail Ride", blurb: "Ride 500 meters.", key: "ride_m", target: 500, coins: 30, xp: 12),
        .init(title: "Hop Over", blurb: "Jump 4 times while riding.", key: "jumps", target: 4, coins: 25, xp: 10),
        .init(title: "Spa Day", blurb: "Brush your horse twice.", key: "brush", target: 2, coins: 20, xp: 8),
        .init(title: "Squeaky Clean", blurb: "Wash your horse.", key: "wash", target: 1, coins: 22, xp: 9),
        .init(title: "Gardener", blurb: "Harvest a crop.", key: "harvest", target: 1, coins: 25, xp: 10),
        .init(title: "Wind in the Mane", blurb: "Gallop for 20 seconds.", key: "gallop_s", target: 20, coins: 25, xp: 10),
        .init(title: "Apple Snack", blurb: "Pick 2 orchard apples.", key: "apples", target: 2, coins: 18, xp: 7),
        .init(title: "Show Day", blurb: "Compete in any show.", key: "shows", target: 1, coins: 40, xp: 18),
        .init(title: "Turnout", blurb: "Turn a horse out to pasture.", key: "pasture", target: 1, coins: 15, xp: 6),
        .init(title: "Gatherer", blurb: "Gather 3 resources.", key: "gather", target: 3, coins: 20, xp: 8),
        .init(title: "Town Errand", blurb: "Talk to any shopkeeper.", key: "talk_npc", target: 1, coins: 18, xp: 8),
        .init(title: "Beach Day", blurb: "Visit the beach.", key: "visit_beach", target: 1, coins: 22, xp: 10),
    ]

    static func issueTrailTasks(day: Int, counters: [String: Int]) -> [QuestState] {
        let start = ((day - 1) * 4) % trailPool.count
        var picks: [TrailTemplate] = []
        for offset in 0..<4 {
            picks.append(trailPool[(start + offset) % trailPool.count])
        }
        return picks.enumerated().map { idx, t in
            let kind: QuestObjective.Kind = t.key.hasPrefix("visit_") ? .visit : .count
            return QuestState(
                id: "trail_\(day)_\(idx)_\(t.key)",
                title: t.title,
                blurb: t.blurb,
                kind: "trail",
                objective: QuestObjective(kind: kind, key: t.key, target: t.target),
                base: counters[t.key] ?? 0,
                progress: 0,
                done: false,
                rewardCoins: t.coins,
                rewardXp: t.xp,
                day: day
            )
        }
    }

    static func refreshProgress(_ quests: inout [QuestState], counters: [String: Int], explored: [String] = []) {
        for i in quests.indices where !quests[i].done {
            let q = quests[i]
            switch q.objective.kind {
            case .visit:
                let place = q.objective.key.replacingOccurrences(of: "visit_", with: "")
                let visited = explored.contains(place) || (counters[q.objective.key] ?? 0) > q.base
                quests[i].progress = visited ? q.objective.target : 0
                if visited { quests[i].done = true }
            case .count, .show:
                let cur = counters[q.objective.key] ?? 0
                let prog = max(0, cur - q.base)
                quests[i].progress = min(q.objective.target, prog)
                if quests[i].progress >= q.objective.target {
                    quests[i].done = true
                }
            }
        }
    }

    /// Story / NPC beats unlocked by level + counters + story chain (P19).
    static func issueNPCQuests(level: Int, counters: [String: Int], done: [String]) -> [QuestState] {
        var out: [QuestState] = []
        func add(id: String, title: String, blurb: String, key: String, target: Int, coins: Int, xp: Int, kind: QuestObjective.Kind = .count) {
            guard !done.contains(id) else { return }
            out.append(QuestState(
                id: id, title: title, blurb: blurb, kind: "npc",
                objective: QuestObjective(kind: kind, key: key, target: target),
                base: counters[key] ?? 0, progress: 0, done: false,
                rewardCoins: coins, rewardXp: xp, day: 0
            ))
        }
        add(id: "npc_nina_barn", title: "Nina’s Barn", blurb: "Buy barn paint at Mark’s.", key: "barn_paint", target: 1, coins: 40, xp: 15)
        add(id: "npc_meet_mary", title: "Meet Mary", blurb: "Talk to Mary at Treats.", key: "talk_mary", target: 1, coins: 20, xp: 8)
        // Story chain: Nina’s barn → clear debris → meet town → restore pasture
        if done.contains("npc_nina_barn") {
            add(id: "story_clear_debris", title: "Clear the Yard", blurb: "Mow or clear ranch debris.", key: "clear", target: 1, coins: 35, xp: 14)
            add(id: "story_visit_town", title: "Town Square", blurb: "Discover the town plaza.", key: "visit_townPlaza", target: 1, coins: 30, xp: 12, kind: .visit)
        }
        if done.contains("story_clear_debris") {
            add(id: "story_feed_morgan", title: "First Bond", blurb: "Feed and water your Morgan.", key: "feed", target: 2, coins: 28, xp: 12)
        }
        if done.contains("story_visit_town") {
            add(id: "story_gary_tack", title: "Proper Tack", blurb: "Talk to Gary at the tack shop.", key: "talk_gary", target: 1, coins: 25, xp: 10)
        }
        if done.contains("story_feed_morgan") && done.contains("story_gary_tack") {
            add(id: "story_first_show", title: "Show Yourself", blurb: "Enter any arena show.", key: "shows", target: 1, coins: 55, xp: 22)
        }
        if level >= 2 {
            add(id: "npc_mary_treats", title: "Mary’s Favor", blurb: "Feed your horse 3 times.", key: "feed", target: 3, coins: 35, xp: 12)
            add(id: "npc_frank_seeds", title: "Frank’s Plot", blurb: "Plant any seed.", key: "plant", target: 1, coins: 30, xp: 12)
        }
        if level >= 3 {
            add(id: "npc_rosa_tame", title: "Rosa’s Challenge", blurb: "Tame a wild horse.", key: "tame", target: 1, coins: 80, xp: 30)
            add(id: "npc_mark_mower", title: "Mark’s Lawn", blurb: "Mow the ranch lawn.", key: "clear", target: 1, coins: 35, xp: 14)
        }
        if level >= 4 {
            add(id: "npc_show_first", title: "First Ribbon", blurb: "Compete in any show.", key: "shows", target: 1, coins: 60, xp: 25)
            add(id: "npc_visit_beach", title: "Shore Ride", blurb: "Discover the beach.", key: "visit_beach", target: 1, coins: 45, xp: 18, kind: .visit)
        }
        if level >= 5 {
            add(id: "npc_juan_breed", title: "Juan’s Foal", blurb: "Talk to Juan about breeding.", key: "talk_juan", target: 1, coins: 40, xp: 16)
            add(id: "npc_gather_gem", title: "Sparkle Hunt", blurb: "Gather a gem or crystal.", key: "gather_gem", target: 1, coins: 55, xp: 20)
        }
        if level >= 6 {
            add(id: "npc_trailer", title: "Hit the Road", blurb: "Buy the horse trailer at Mark’s.", key: "upgrade_trailer", target: 1, coins: 70, xp: 28)
        }
        if level >= 7 && done.contains("story_first_show") {
            add(id: "story_restore_fame", title: "Emerald Again", blurb: "Reach level 8 or earn another ribbon.", key: "shows", target: 2, coins: 90, xp: 36)
        }
        return out
    }

    static func mergeNPC(into quests: inout [QuestState], level: Int, counters: [String: Int], done: [String], explored: [String] = []) {
        let npc = issueNPCQuests(level: level, counters: counters, done: done)
        for q in npc where !quests.contains(where: { $0.id == q.id }) {
            quests.append(q)
        }
        refreshProgress(&quests, counters: counters, explored: explored)
    }

    static func dialogue(for place: WorldPlace) -> (name: String, line: String, talkKey: String)? {
        switch place {
        case .maryTreats: return ("Mary", "Treats keep spirits high — and trust climbs faster.", "talk_mary")
        case .garyTack: return ("Gary", "Good tack is half the ride. English or western — your call.", "talk_gary")
        case .rayBoutique: return ("Ray", "Ranch neutrals, show jackets — look the part.", "talk_ray")
        case .markEquipment: return ("Mark", "Mower’s ten coins. Auto-care when you’re ready for level 3.", "talk_mark")
        case .frankGarden: return ("Frank", "Seeds in, water often, harvest when the beds glow.", "talk_frank")
        case .rosaHorses: return ("Rosa", "Tiered Morgans when you’ve got stalls and coins.", "talk_rosa")
        case .juanBreeding: return ("Juan", "Two owned horses, level 3, and a free stall — we’ll talk foals.", "talk_juan")
        default: return nil
        }
    }
}
