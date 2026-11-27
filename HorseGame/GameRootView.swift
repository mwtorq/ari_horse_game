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
            List(ShopCatalog.forShop(shop), id: \.id) { item in
                VStack(alignment: .leading) {
                    Text(item.name).font(.headline)
                    Text(item.desc).font(.caption)
                    Text("\(item.price) coins · Lv \(item.level)").font(.caption2)
                }
                .swipeActions {
                    Button("Buy") {
                        buy(item)
                    }.tint(.green)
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
            Text(running ? "Run in progress…" : "Tap to ride a timed course")
            Text("Score: \(score)")
            Button(running ? "Finish" : "Start") {
                if running {
                    session.mutate { s in
                        s.coins += max(5, score / 2)
                        s.addXP(max(8, score / 3))
                        s.bump("shows")
                    }
                    session.flash("\(kind.label) score \(score)")
                    session.panel = .none
                } else {
                    running = true
                    score = Int.random(in: 40...95)
                }
            }
            .buttonStyle(RanchButtonStyle(primary: true))
            Button("Cancel") { session.panel = .none }
        }
        .padding(24)
    }
}
