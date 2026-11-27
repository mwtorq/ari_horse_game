import SwiftUI
import SpriteKit

struct GameRootView: View {
    @ObservedObject var session: GameSession
    @State private var holder = SceneHolder()

    var body: some View {
        ZStack {
            GeometryReader { geo in
                SpriteView(scene: holder.scene(size: geo.size, session: session))
                    .ignoresSafeArea()
            }
            VStack {
                Spacer()
                HStack(spacing: 10) {
                    Button("Interact") { holder.gameScene?.interact() }
                    Button("Brush") { holder.gameScene?.careBrush() }
                    Button("Water") { holder.gameScene?.careWater() }
                    Button("Quests") { session.panel = .quests }
                    Button("Travel") { session.panel = .travel }
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.18, green: 0.48, blue: 0.38))
                .padding(.bottom, 12)
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .travel = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            TravelSheet(session: session, onTravel: { place in
                holder.gameScene?.teleport(to: place)
                session.panel = .none
            })
        }
        .sheet(isPresented: Binding(
            get: { if case .shop = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            if case .shop(let shop) = session.panel {
                ShopSheet(session: session, shop: shop)
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .show = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            if case .show(let kind) = session.panel {
                ShowSheet(session: session, kind: kind)
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .quests = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            QuestSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .farm = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            FarmSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .rosa = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            RosaSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .juan = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            JuanSheet(session: session)
        }
    }
}

final class SceneHolder {
    private(set) var gameScene: GameScene?
    func scene(size: CGSize, session: GameSession) -> GameScene {
        if let gameScene {
            if gameScene.size != size { gameScene.size = size }
            return gameScene
        }
        let created = GameScene(size: size, session: session)
        gameScene = created
        return created
    }
}

struct ShopSheet: View {
    @ObservedObject var session: GameSession
    let shop: String
    var body: some View {
        NavigationStack {
            List {
                Section("Buy") {
                    ForEach(ShopCatalog.forShop(shop), id: \.id) { item in
                        VStack(alignment: .leading) {
                            Text(item.name).font(.headline)
                            Text(item.desc).font(.caption)
                            Text("\(item.price) coins · Lv \(item.level)").font(.caption2)
                        }
                        .swipeActions {
                            Button("Buy") { buy(item) }.tint(.green)
                        }
                    }
                }
                Section("Sell to NPC") {
                    let buyers = ShopCatalog.buyers[shop] ?? []
                    let pack = session.save.inventory.filter { buyers.contains($0.id) && $0.qty > 0 }
                    if pack.isEmpty {
                        Text("Nothing they want in your pack").font(.caption).foregroundStyle(.secondary)
                    } else {
                        ForEach(pack, id: \.id) { item in
                            HStack {
                                Text("\(item.id) ×\(item.qty)")
                                Spacer()
                                Text("\(ShopCatalog.sellPrice(for: item.id))c").foregroundStyle(.secondary)
                            }
                            .swipeActions {
                                Button("Sell") {
                                    var msg = ""
                                    session.mutate { msg = $0.sellToNPC(itemId: item.id, shop: shop) }
                                    session.flash(msg)
                                }.tint(.orange)
                            }
                        }
                    }
                }
            }
            .navigationTitle(shop.capitalized)
            .toolbar { Button("Close") { session.panel = .none } }
        }
    }

    private func buy(_ item: ShopItemDef) {
        if item.id == "lawn_mower" {
            var msg = ""; session.mutate { msg = $0.buyMower() }; session.flash(msg); return
        }
        if item.id == "auto_care" {
            var msg = ""; session.mutate { msg = $0.buyAutoCare() }; session.flash(msg); return
        }
        var flash = "Bought \(item.name)"
        session.mutate { s in
            if s.level < item.level { flash = "Need level \(item.level)"; return }
            if s.coins < item.price { flash = "Need \(item.price) coins"; return }
            s.coins -= item.price
            if item.kind == "outfit" { s.ownedOutfits.append(item.id) }
            if item.kind == "tack" { s.ownedTack.append(item.id) }
            if item.kind == "upgrade" { s.upgrades.append(item.id) }
            if let i = s.inventory.firstIndex(where: { $0.id == item.id }) {
                s.inventory[i].qty += 1
            } else if item.kind != "upgrade" && item.kind != "outfit" && item.kind != "tack" {
                s.inventory.append(InventoryItem(id: item.id, qty: 1))
            }
            if item.effect == "upgrade_paint" { s.weathered = max(0, s.weathered - 0.4) }
            s.bump("buy_any")
            s.addXP(3)
        }
        session.flash(flash)
    }
}

struct TravelSheet: View {
    @ObservedObject var session: GameSession
    var onTravel: (WorldPlace) -> Void
    var body: some View {
        NavigationStack {
            List(WorldPlace.allCases, id: \.rawValue) { place in
                let known = session.save.canFastTravel(to: place)
                Button {
                    if known { onTravel(place) }
                    else { session.flash("Not discovered yet") }
                } label: {
                    HStack {
                        Text(place.label)
                        Spacer()
                        Text(known ? "Go" : "Locked").foregroundStyle(known ? .green : .secondary)
                    }
                }
            }
            .navigationTitle("Fast travel")
            .toolbar { Button("Close") { session.panel = .none } }
        }
    }
}

struct ShowSheet: View {
    @ObservedObject var session: GameSession
    let kind: ShowKind
    @State private var score = 0
    @State private var running = false
    var body: some View {
        VStack(spacing: 16) {
            Text(kind.label).font(.custom("AvenirNext-Bold", size: 24))
            Text(running ? "Run in progress…" : kind == .dressage
                  ? "Passage · piaffe · pirouette score your test"
                  : "Tap to ride a timed course")
            Text("Score: \(score)")
            Button(running ? "Finish" : "Start") {
                if running {
                    session.mutate { s in
                        s.coins += max(5, score / 2)
                        s.addXP(max(8, score / 3))
                        s.bump("shows")
                        QuestSystem.refreshProgress(&s.activeQuests, counters: s.counters)
                        s.claimFinishedQuests()
                    }
                    session.flash("\(kind.label) score \(score)")
                    session.panel = .none
                } else {
                    running = true
                    let base = Int.random(in: 40...95)
                    score = kind == .dressage ? min(100, base + 8) : base
                }
            }
            .buttonStyle(RanchButtonStyle(primary: true))
            Button("Cancel") { session.panel = .none }
        }
        .padding(24)
    }
}

struct QuestSheet: View {
    @ObservedObject var session: GameSession
    var body: some View {
        NavigationStack {
            List {
                Section("Today’s trail (day \(session.save.clock.dayIndex))") {
                    ForEach(session.save.activeQuests) { q in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(q.title).font(.headline)
                                Spacer()
                                Text(q.progressText).font(.caption).foregroundStyle(q.done ? .green : .secondary)
                            }
                            Text(q.blurb).font(.caption)
                            Text("+\(q.rewardCoins)c · +\(q.rewardXp) XP").font(.caption2)
                        }
                    }
                }
                if !session.save.questsDone.isEmpty {
                    Section("Completed (\(session.save.questsDone.count))") {
                        Text(session.save.questsDone.suffix(8).joined(separator: ", "))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Quests")
            .toolbar { Button("Close") { session.panel = .none } }
        }
    }
}

struct FarmSheet: View {
    @ObservedObject var session: GameSession
    var body: some View {
        NavigationStack {
            List {
                Section("Seeds in pack") {
                    let seeds = session.save.inventory.filter { $0.id.hasPrefix("seed_") && $0.qty > 0 }
                    if seeds.isEmpty {
                        Text("Buy seeds at Frank’s Garden").font(.caption).foregroundStyle(.secondary)
                    } else {
                        ForEach(seeds, id: \.id) { s in
                            Text("\(s.id) ×\(s.qty)")
                        }
                    }
                }
                Section("Plots") {
                    ForEach(Array(session.save.plots.enumerated()), id: \.offset) { idx, plot in
                        VStack(alignment: .leading) {
                            if let seed = plot.seedId {
                                Text("Plot \(idx + 1): \(seed) · \(Int(plot.grown * 100))%\(plot.watered ? " · watered" : "")")
                                HStack {
                                    Button("Water") {
                                        var msg = ""
                                        session.mutate { msg = $0.waterPlot(idx) }
                                        session.flash(msg)
                                    }
                                    Button("Harvest") {
                                        var msg = ""
                                        session.mutate { msg = $0.harvestPlot(idx) }
                                        session.flash(msg)
                                    }
                                }.font(.caption)
                            } else {
                                Text("Plot \(idx + 1): empty")
                                let seeds = session.save.inventory.filter { $0.id.hasPrefix("seed_") && $0.qty > 0 }
                                ForEach(seeds, id: \.id) { s in
                                    Button("Plant \(s.id)") {
                                        var msg = ""
                                        session.mutate { msg = $0.plantSeed(plotIndex: idx, seedId: s.id) }
                                        session.flash(msg)
                                    }.font(.caption)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Garden")
            .toolbar { Button("Close") { session.panel = .none } }
        }
    }
}

struct RosaSheet: View {
    @ObservedObject var session: GameSession
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Rosa’s Horses").font(.custom("AvenirNext-Bold", size: 22))
                Text("Buy a market Morgan for 275 coins. Needs a free stall.")
                    .font(.custom("AvenirNext-Medium", size: 15))
                Text("Coins: \(session.save.coins) · Owned: \(session.save.horses.filter(\.owned).count)/\(GameSave.stallCount)")
                    .font(.caption)
                Button("Buy horse (275c)") {
                    var msg = ""
                    session.mutate { msg = $0.buyRosaHorse() }
                    session.flash(msg)
                }
                .buttonStyle(RanchButtonStyle(primary: true))
                Button("Close") { session.panel = .none }
                Spacer()
            }
            .padding(24)
        }
    }
}

struct JuanSheet: View {
    @ObservedObject var session: GameSession
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Juan’s Breeding").font(.custom("AvenirNext-Bold", size: 22))
                Text("Breed two owned horses into a foal (Lv 3 · 120 coins · free stall).")
                    .font(.custom("AvenirNext-Medium", size: 15))
                Text("Owned: \(session.save.horses.filter(\.owned).count) · Level \(session.save.level)")
                    .font(.caption)
                Button("Breed foal (120c)") {
                    var msg = ""
                    session.mutate { msg = $0.breedBasic() }
                    session.flash(msg)
                }
                .buttonStyle(RanchButtonStyle(primary: true))
                Button("Close") { session.panel = .none }
                Spacer()
            }
            .padding(24)
        }
    }
}
