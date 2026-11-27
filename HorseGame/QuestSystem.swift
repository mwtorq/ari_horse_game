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
    ]

    static func issueTrailTasks(day: Int, counters: [String: Int]) -> [QuestState] {
        let start = ((day - 1) * 4) % trailPool.count
        var picks: [TrailTemplate] = []
        for offset in 0..<4 {
            picks.append(trailPool[(start + offset) % trailPool.count])
        }
        return picks.enumerated().map { idx, t in
            QuestState(
                id: "trail_\(day)_\(idx)_\(t.key)",
                title: t.title,
                blurb: t.blurb,
                kind: "trail",
                objective: QuestObjective(kind: .count, key: t.key, target: t.target),
                base: counters[t.key] ?? 0,
                progress: 0,
                done: false,
                rewardCoins: t.coins,
                rewardXp: t.xp,
                day: day
            )
        }
    }

    static func refreshProgress(_ quests: inout [QuestState], counters: [String: Int]) {
        for i in quests.indices where !quests[i].done {
            let q = quests[i]
            let cur = counters[q.objective.key] ?? 0
            let prog = max(0, cur - q.base)
            quests[i].progress = min(q.objective.target, prog)
            if quests[i].progress >= q.objective.target {
                quests[i].done = true
            }
        }
    }

    /// Story / NPC beats unlocked by level + counters (P19).
    static func issueNPCQuests(level: Int, counters: [String: Int], done: [String]) -> [QuestState] {
        var out: [QuestState] = []
        func add(id: String, title: String, blurb: String, key: String, target: Int, coins: Int, xp: Int) {
            guard !done.contains(id) else { return }
            out.append(QuestState(
                id: id, title: title, blurb: blurb, kind: "npc",
                objective: QuestObjective(kind: .count, key: key, target: target),
                base: counters[key] ?? 0, progress: 0, done: false,
                rewardCoins: coins, rewardXp: xp, day: 0
            ))
        }
        add(id: "npc_nina_barn", title: "Nina’s Barn", blurb: "Buy barn paint at Mark’s.", key: "barn_paint", target: 1, coins: 40, xp: 15)
        if level >= 2 {
            add(id: "npc_mary_treats", title: "Mary’s Favor", blurb: "Feed your horse 3 times.", key: "feed", target: 3, coins: 35, xp: 12)
        }
        if level >= 3 {
            add(id: "npc_rosa_tame", title: "Rosa’s Challenge", blurb: "Tame a wild horse.", key: "tame", target: 1, coins: 80, xp: 30)
        }
        if level >= 4 {
            add(id: "npc_show_first", title: "First Ribbon", blurb: "Compete in any show.", key: "shows", target: 1, coins: 60, xp: 25)
        }
        return out
    }

    static func mergeNPC(into quests: inout [QuestState], level: Int, counters: [String: Int], done: [String]) {
        let npc = issueNPCQuests(level: level, counters: counters, done: done)
        for q in npc where !quests.contains(where: { $0.id == q.id }) {
            quests.append(q)
        }
        refreshProgress(&quests, counters: counters)
    }
}
