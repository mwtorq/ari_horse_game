import SwiftUI
import UIKit

enum AppPhase: Equatable {
    case title
    case creator
    case opening
    case playing
    /// `-StartScene worldmap` — immersive SceneKit world map (`WorldMap3DView`).
    case worldMap
}

struct TitleView: View {
    var onContinue: (GameSave) -> Void
    var onNew: () -> Void
    @State private var profileTick = 0
    @State private var renameId: String?
    @State private var renamePlayer = ""
    @State private var renameFarm = ""
    private var profiles: [(id: String, name: String, farm: String, level: Int, lastPlayed: TimeInterval)] {
        _ = profileTick
        return GameSave.listProfiles()
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.45, green: 0.72, blue: 0.95), Color(red: 0.35, green: 0.58, blue: 0.32)],
                startPoint: .top, endPoint: .bottom
            ).ignoresSafeArea()
            VStack(spacing: 16) {
                Text("A Horse Chapter")
                    .font(.custom("AvenirNext-Bold", size: 34))
                Text("Horse Game")
                    .font(.custom("AvenirNext-Medium", size: 16))
                    .opacity(0.8)
                if profiles.isEmpty, let save = GameSave.load() {
                    Button("Continue — \(save.playerName)") { onContinue(save) }
                        .buttonStyle(RanchButtonStyle(primary: true))
                    Text("\(save.farmName) · Lv \(save.level) · Day \(save.clock.dayIndex)")
                        .font(.custom("AvenirNext-Medium", size: 13))
                } else if !profiles.isEmpty {
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(profiles, id: \.id) { p in
                                VStack(spacing: 6) {
                                    HStack(spacing: 8) {
                                        Button("\(p.name) — \(p.farm) · Lv \(p.level)") {
                                            if var s = GameSave.load(id: p.id) {
                                                s.touchPlayed()
                                                s.save()
                                                onContinue(s)
                                            }
                                        }
                                        .buttonStyle(RanchButtonStyle(primary: p.id == GameSave.load()?.profileId))
                                        Button("Edit") {
                                            renameId = p.id
                                            renamePlayer = p.name
                                            renameFarm = p.farm
                                        }
                                        .font(.caption)
                                        Button("Delete") {
                                            GameSave.deleteProfile(id: p.id)
                                            profileTick += 1
                                        }
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                    }
                                    Text(Self.relativePlay(p.lastPlayed))
                                        .font(.custom("AvenirNext-Medium", size: 11))
                                        .foregroundStyle(.secondary)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    if renameId == p.id {
                                        TextField("Rider", text: $renamePlayer)
                                            .textFieldStyle(.roundedBorder)
                                        TextField("Farm", text: $renameFarm)
                                            .textFieldStyle(.roundedBorder)
                                        Button("Save names") {
                                            if var s = GameSave.load(id: p.id) {
                                                _ = s.renameProfile(player: renamePlayer, farm: renameFarm)
                                                renameId = nil
                                                profileTick += 1
                                            }
                                        }
                                        .font(.caption)
                                    }
                                }
                            }
                        }
                    }
                    .frame(maxHeight: 220)
                }
                Button("New profile") { onNew() }
                    .buttonStyle(RanchButtonStyle(primary: profiles.isEmpty && GameSave.load() == nil))
            }
            .padding(28)
        }
    }

    private static func relativePlay(_ t: TimeInterval) -> String {
        let ago = Date().timeIntervalSince1970 - t
        if ago < 60 { return "Played just now" }
        if ago < 3600 { return "Played \(Int(ago / 60))m ago" }
        if ago < 86_400 { return "Played \(Int(ago / 3600))h ago" }
        return "Played \(Int(ago / 86_400))d ago"
    }
}

enum HorseSexOption: String, CaseIterable, Hashable {
    case mare, stallion, gelding
    var label: String { rawValue.capitalized }
}

struct CreatorFlowView: View {
    var onCancel: () -> Void = {}
    var onDone: (GameSave) -> Void
    @State private var tab: CreatorTab = .you
    @State private var playerName = ""
    @State private var horseName = ""
    @State private var farmName = "Emerald Pasture"
    @State private var look = PlayerLook.default
    @State private var coat: MorganCoat = .bay
    @State private var tack: AppearanceCatalog.Tack = .english
    @State private var horseSex: HorseSexOption = .mare
    @State private var spin: Double = 0

    private enum CreatorTab: String, CaseIterable {
        case you = "You"
        case horse = "Your Morgan"
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.91, blue: 0.93),
                    Color(red: 0.78, green: 0.88, blue: 0.70)
                ],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()

            VStack(spacing: 0) {
                creatorPreview
                    .frame(height: 210)
                    .padding(.top, 8)

                HStack(spacing: 0) {
                    ForEach(CreatorTab.allCases, id: \.self) { t in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) { tab = t }
                        } label: {
                            VStack(spacing: 6) {
                                Text(t.rawValue)
                                    .font(.custom("AvenirNext-DemiBold", size: 15))
                                Capsule()
                                    .fill(tab == t ? Color(red: 0.18, green: 0.48, blue: 0.38) : Color.clear)
                                    .frame(width: 36, height: 3)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(tab == t ? Color.white.opacity(0.95) : Color.black.opacity(0.06))
                            .foregroundStyle(tab == t ? Color(red: 0.18, green: 0.42, blue: 0.34) : .primary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(Color.black.opacity(0.06), lineWidth: 1))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)

                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        if tab == .you {
                            Text("Create your profile")
                                .font(.custom("AvenirNext-Bold", size: 24))
                            field("Your name", $playerName, "Ari")
                            field("Farm name", $farmName, "Emerald Pasture")
                            Text("Shown on the ranch gate and Mom's photos.")
                                .font(.custom("AvenirNext-Medium", size: 12))
                                .foregroundStyle(.secondary)
                            labeledChips("I am a", PlayerGender.allCases.map { ($0, $0 == .female ? "Girl" : "Boy") }, look.gender) { g in
                                look.gender = g
                            }
                            labeledChips("Skin", SkinTone.allCases.map { ($0, $0.rawValue.capitalized) }, look.skin) { look.skin = $0 }
                            if look.gender == .female {
                                labeledChips("Hair", AppearanceCatalog.GirlHair.allCases.map { ($0, $0.label.capitalized) }, look.girlHair) { look.girlHair = $0 }
                            } else {
                                labeledChips("Hair", AppearanceCatalog.BoyHair.allCases.map { ($0, $0.label) }, look.boyHair) { look.boyHair = $0 }
                            }
                            labeledChips("Hair color", HairColor.allCases.map { ($0, $0.rawValue.capitalized) }, look.hairColor) { look.hairColor = $0 }
                            labeledChips("Shirt", AppearanceCatalog.Shirt.allCases.map { ($0, $0.label) }, look.shirt) { look.shirt = $0 }
                            labeledChips("Pants", AppearanceCatalog.Pants.allCases.map { ($0, $0.label) }, look.pants) { look.pants = $0 }
                            labeledChips("Boots", AppearanceCatalog.Shoes.allCases.map { ($0, $0.label) }, look.shoes) { look.shoes = $0 }
                            Button("Next: your Morgan →") { withAnimation { tab = .horse } }
                                .buttonStyle(RanchButtonStyle(primary: true))
                        } else {
                            Text("Your Morgan")
                                .font(.custom("AvenirNext-Bold", size: 24))
                            field("Horse's name", $horseName, "Clover")
                            labeledChips("Sex", HorseSexOption.allCases.map { ($0, $0.label) }, horseSex) { horseSex = $0 }
                            Text("Mares and stallions can breed later. Geldings are calm companions.")
                                .font(.custom("AvenirNext-Medium", size: 12))
                                .foregroundStyle(.secondary)
                            labeledChips("Coat", MorganCoat.allCases.map { ($0, $0.rawValue.capitalized) }, coat) { coat = $0 }
                            labeledChips("Tack", AppearanceCatalog.Tack.allCases.map { ($0, $0.label) }, tack) { tack = $0 }
                            Text("You can buy more tack sets at Gary's later.")
                                .font(.custom("AvenirNext-Medium", size: 12))
                                .foregroundStyle(.secondary)
                            Text("Story opens in your NYC apartment — Mom's call, Nina's farm photos, then the drive to \(farmName.isEmpty ? "Emerald Pasture" : farmName).")
                                .font(.custom("AvenirNext-Medium", size: 12))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                            HStack(spacing: 10) {
                                Button("← Back") { withAnimation { tab = .you } }
                                    .buttonStyle(RanchButtonStyle(primary: false))
                            Button("Begin the story") { finish(skipStory: false) }
                                .buttonStyle(RanchButtonStyle(primary: true))
                            Text("NYC apartment → Mom's call → drive to \(farmName.isEmpty ? "Emerald Pasture" : farmName)")
                                .font(.custom("AvenirNext-Medium", size: 11))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                            }
                            Button("Skip story — start at the ranch") { finish(skipStory: true) }
                                .buttonStyle(RanchButtonStyle(primary: false))
                            Text("Skip jumps to \(farmName.isEmpty ? "Emerald Pasture" : farmName) morning — Day 1 care.")
                                .font(.custom("AvenirNext-Medium", size: 11))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Button("Cancel") { onCancel() }
                            .font(.custom("AvenirNext-Medium", size: 14))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.bottom, 24)
                    }
                    .padding(18)
                }
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 12).repeatForever(autoreverses: false)) { spin = .pi * 2 }
        }
    }

    private var creatorPreview: some View {
        TimelineView(.animation(minimumInterval: 1 / 30)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            ZStack(alignment: .bottomTrailing) {
                Canvas { ctx, size in
                    // Soft HT meadow backdrop (map bar — dry emerald, not pond-green)
                    let sky = Gradient(colors: [
                        Color(red: 0.58, green: 0.78, blue: 0.94),
                        Color(red: 0.82, green: 0.90, blue: 0.72)
                    ])
                    ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .linearGradient(sky, startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)))
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.7, y: size.height * 0.08, width: 36, height: 36)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.55).opacity(0.85)))
                    var hills = Path()
                    hills.move(to: CGPoint(x: 0, y: size.height))
                    for i in 0...12 {
                        let x = size.width * CGFloat(i) / 12
                        let y = size.height * (0.58 + 0.04 * sin(CGFloat(i) * 0.7 + t * 0.2))
                        hills.addLine(to: CGPoint(x: x, y: y))
                    }
                    hills.addLine(to: CGPoint(x: size.width, y: size.height))
                    hills.closeSubpath()
                    ctx.fill(hills, with: .color(Color(red: 0.36, green: 0.58, blue: 0.30).opacity(0.9)))
                    // Soft fence rail behind the preview
                    ctx.fill(Path(CGRect(x: size.width * 0.08, y: size.height * 0.62, width: size.width * 0.84, height: 2)), with: .color(Color.white.opacity(0.45)))
                    for i in 0..<6 {
                        let fx = size.width * (0.12 + CGFloat(i) * 0.14)
                        ctx.fill(Path(CGRect(x: fx, y: size.height * 0.58, width: 3, height: size.height * 0.12)), with: .color(Color.white.opacity(0.4)))
                    }
                    let floor = Path(ellipseIn: CGRect(x: size.width * 0.10, y: size.height * 0.74, width: size.width * 0.80, height: size.height * 0.20))
                    ctx.fill(floor, with: .color(Color(red: 0.58, green: 0.48, blue: 0.34).opacity(0.55)))
                    drawPreviewHorse(ctx: ctx, size: size, t: t)
                    drawPreviewRider(ctx: ctx, size: size, t: t)
                }
                // Pink phone prop (B95 teaser) when creating You.
                if tab == .you {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color(red: 1.0, green: 0.72, blue: 0.82), Color(red: 0.95, green: 0.55, blue: 0.70)],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 36, height: 64)
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .fill(Color(red: 0.08, green: 0.10, blue: 0.14))
                                .padding(4)
                        )
                        .overlay(alignment: .top) {
                            Capsule().fill(Color.black.opacity(0.2)).frame(width: 12, height: 3).padding(.top, 6)
                        }
                        .rotationEffect(.degrees(-12))
                        .padding(.trailing, 28)
                        .padding(.bottom, 18)
                        .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.55))
                .padding(.horizontal, 14)
        )
    }

    private func drawPreviewRider(ctx: GraphicsContext, size: CGSize, t: Double) {
        // Ride-and-Rescue proportions — taller/slimmer, not chunky.
        let cx = size.width * 0.64 + sin(t * 0.4) * 5
        let cy = size.height * 0.48
        let skin = color(for: look.skin)
        let hair = color(for: look.hairColor)
        let shirt = Color(uiColor: look.shirt.color)
        let pants = Color(uiColor: look.pants.color)
        let boots = Color(red: 0.32, green: 0.20, blue: 0.12)
        ctx.fill(Path(ellipseIn: CGRect(x: cx - 12, y: cy - 62, width: 24, height: 26)), with: .color(skin))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 14, y: cy - 38, width: 28, height: 40), cornerRadius: 7), with: .color(shirt))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 12, y: cy, width: 24, height: 38), cornerRadius: 5), with: .color(pants))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 14, y: cy + 34, width: 12, height: 14), cornerRadius: 3), with: .color(boots))
        ctx.fill(Path(roundedRect: CGRect(x: cx + 2, y: cy + 34, width: 12, height: 14), cornerRadius: 3), with: .color(boots))
        if look.gender == .female {
            ctx.fill(Path(ellipseIn: CGRect(x: cx - 20, y: cy - 66, width: 40, height: 26)), with: .color(hair.opacity(0.95)))
        } else {
            ctx.fill(Path(ellipseIn: CGRect(x: cx - 14, y: cy - 66, width: 28, height: 14)), with: .color(hair))
        }
    }

    private func drawPreviewHorse(ctx: GraphicsContext, size: CGSize, t: Double) {
        // Graceful Morgan — longer body, finer legs (R&R / HT bar).
        let cx = size.width * 0.34 + cos(t * 0.35) * 4
        let cy = size.height * 0.56
        let coatColors = Theme.horseCoat(coat)
        let body = Color(uiColor: coatColors.body)
        let mane = Color(uiColor: coatColors.mane)
        // Soft ground shadow
        ctx.fill(Path(ellipseIn: CGRect(x: cx - 40, y: cy + 38, width: 90, height: 12)), with: .color(Color.black.opacity(0.12)))
        // Barrel + neck + head
        ctx.fill(Path(roundedRect: CGRect(x: cx - 50, y: cy - 16, width: 86, height: 30), cornerRadius: 14), with: .color(body))
        ctx.fill(Path(ellipseIn: CGRect(x: cx + 26, y: cy - 40, width: 28, height: 30)), with: .color(body))
        ctx.fill(Path(roundedRect: CGRect(x: cx + 44, y: cy - 30, width: 20, height: 12), cornerRadius: 5), with: .color(body))
        // Ear
        ctx.fill(Path(roundedRect: CGRect(x: cx + 48, y: cy - 46, width: 5, height: 10), cornerRadius: 2), with: .color(body))
        // Legs (finer)
        for xOff in [-38.0, -22.0, 6.0, 22.0] as [CGFloat] {
            let bob = sin(t * 3 + Double(xOff)) * 1.5
            ctx.fill(Path(roundedRect: CGRect(x: cx + xOff, y: cy + 10 + bob, width: 6, height: 32), cornerRadius: 2), with: .color(body.opacity(0.94)))
            ctx.fill(Path(roundedRect: CGRect(x: cx + xOff - 1, y: cy + 38 + bob, width: 8, height: 5), cornerRadius: 2), with: .color(Color(red: 0.18, green: 0.14, blue: 0.12)))
        }
        // Mane + tail
        ctx.fill(Path(roundedRect: CGRect(x: cx + 30, y: cy - 44, width: 8, height: 22), cornerRadius: 3), with: .color(mane))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 58, y: cy - 8, width: 10, height: 40), cornerRadius: 4), with: .color(mane))
        // Eye
        ctx.fill(Path(ellipseIn: CGRect(x: cx + 52, y: cy - 28, width: 4, height: 4)), with: .color(Color.black.opacity(0.7)))
        let pad = Color(uiColor: tack == .western
            ? UIColor(red: 0.55, green: 0.38, blue: 0.22, alpha: 1)
            : UIColor(red: 0.22, green: 0.18, blue: 0.14, alpha: 1))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 16, y: cy - 22, width: 34, height: 12), cornerRadius: 4), with: .color(pad))
        // Bridle hint
        ctx.stroke(Path(ellipseIn: CGRect(x: cx + 42, y: cy - 34, width: 22, height: 18)), with: .color(pad.opacity(0.85)), lineWidth: 1.5)
    }

    private func color(for skin: SkinTone) -> Color {
        switch skin {
        case .light: return Color(uiColor: Theme.skinLight)
        case .medium: return Color(uiColor: Theme.skinMedium)
        case .dark: return Color(uiColor: Theme.skinDark)
        }
    }

    private func color(for hair: HairColor) -> Color {
        switch hair {
        case .brown: return Color(uiColor: Theme.hairBrown)
        case .black: return Color(uiColor: Theme.hairBlack)
        case .blonde: return Color(uiColor: Theme.hairBlonde)
        case .auburn: return Color(uiColor: Theme.hairAuburn)
        case .gray: return Color(uiColor: Theme.hairGray)
        }
    }

    private func finish(skipStory: Bool) {
        var save = GameSave.newGame(
            playerName: playerName,
            horseName: horseName,
            farmName: farmName,
            look: look,
            coat: coat,
            tack: tack,
            horseSex: horseSex.rawValue,
            skipStory: skipStory
        )
        save.save()
        onDone(save)
    }

    private func field(_ title: String, _ text: Binding<String>, _ placeholder: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.custom("AvenirNext-Medium", size: 13)).foregroundStyle(.secondary)
            TextField(placeholder, text: text).textInputAutocapitalization(.words)
                .padding(10).background(Color.white.opacity(0.88)).clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    private func labeledChips<T: Hashable>(_ title: String, _ options: [(T, String)], _ selected: T, _ set: @escaping (T) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.custom("AvenirNext-Medium", size: 13)).foregroundStyle(.secondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(Array(options.enumerated()), id: \.offset) { _, pair in
                        let on = selected == pair.0
                        Button(pair.1) { set(pair.0) }
                            .font(.custom("AvenirNext-DemiBold", size: 13))
                            .padding(.horizontal, 10).padding(.vertical, 7)
                            .background(on ? Color(red: 0.18, green: 0.48, blue: 0.38) : Color.black.opacity(0.08))
                            .foregroundStyle(on ? .white : .primary)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(on ? Color.white.opacity(0.25) : Color.clear, lineWidth: 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
        }
        .padding(12).background(Color.white.opacity(0.86)).clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

// MARK: - Interactive NYC opening (browser opening.ts parity)

private enum OpeningBeat: Int, CaseIterable {
    case nycIntro
    case memoryVideo
    case ninaLine
    case missHay
    case momRing
    case callSit
    case callPassed
    case callOh
    case callCowgirl
    case callFarm
    case callHorse
    case callMe
    case callPhotos
    case photoShow
    case photoMess
    case photoBringBack
    case photoComing
    case driveCity
    case driveHills
    case driveHello
    case driveArrive
    case ranchGate
}

struct OpeningNYCView: View {
    var save: GameSave
    var onFinished: (GameSave) -> Void

    @State private var beat: OpeningBeat = .nycIntro
    @State private var callAnswered = false
    @State private var ringPulse = false
    @State private var fadeOut = false
    @State private var finishing = false
    @State private var autoTask: Task<Void, Never>?
    @StateObject private var apartment3D: OpeningApartment3D
    @ObservedObject private var densifyLoad = DensifyLoadingState.shared

    init(save: GameSave, onFinished: @escaping (GameSave) -> Void) {
        self.save = save
        self.onFinished = onFinished
        _apartment3D = StateObject(wrappedValue: OpeningApartment3D(look: save.look, farmName: save.farmName))
    }

    /// 3D apartment stage for NYC / call / photo beats; nil once the drive starts.
    private var stage3D: OpeningStage3D? {
        switch beat {
        case .nycIntro: return .cityIntro
        case .memoryVideo: return .memoryVideo
        case .ninaLine: return .ninaCue
        case .missHay: return .hayMood
        case .momRing: return callAnswered ? .connected : .ringing
        case .callSit, .callPassed, .callOh, .callCowgirl, .callFarm, .callHorse, .callMe, .callPhotos: return .onCall
        case .photoShow: return .photosBoth
        case .photoMess: return .photosNow
        case .photoBringBack: return .photosThen
        case .photoComing: return .packing
        case .driveCity, .driveHills, .driveHello, .driveArrive, .ranchGate: return nil
        }
    }

    private func syncApartment3D(animated: Bool) {
        guard let stage = stage3D else { return }
        apartment3D.setStage(stage, animated: animated)
    }

    private var horseName: String { save.activeHorse?.name ?? "Clover" }
    private var horseColor: String { (save.activeHorse?.coat ?? .bay).rawValue }
    private var horseSex: String { save.activeHorse?.sex ?? "mare" }

    /// Dolly: couch wide → phone faces camera → farm memory fills the screen (B25/B95).
    private var phoneFocus: CGFloat {
        switch beat {
        case .nycIntro: return 0.72
        case .memoryVideo, .ninaLine: return 1.18
        case .missHay: return 0.92
        default: return 1.0
        }
    }

    private var riderShirtColor: Color {
        Color(uiColor: lookShirtColor)
    }

    private var lookShirtColor: UIColor {
        save.look.shirt.color
    }

    private var onCallBeats: Bool {
        switch beat {
        case .momRing, .callSit, .callPassed, .callOh, .callCowgirl, .callFarm, .callHorse, .callMe, .callPhotos:
            return true
        default: return false
        }
    }

    private var morganCoatColor: Color {
        switch save.activeHorse?.coat ?? .bay {
        case .tan: return Color(red: 0.72, green: 0.55, blue: 0.38)
        case .black: return Color(red: 0.14, green: 0.12, blue: 0.12)
        case .brown: return Color(red: 0.45, green: 0.28, blue: 0.16)
        case .white: return Color(red: 0.92, green: 0.90, blue: 0.86)
        case .bay: return Color(red: 0.55, green: 0.32, blue: 0.18)
        case .chestnut: return Color(red: 0.72, green: 0.38, blue: 0.22)
        case .palomino: return Color(red: 0.90, green: 0.75, blue: 0.42)
        }
    }

    private var riderSkinColor: Color {
        switch save.look.skin {
        case .light: return Color(uiColor: Theme.skinLight)
        case .medium: return Color(uiColor: Theme.skinMedium)
        case .dark: return Color(uiColor: Theme.skinDark)
        }
    }

    private var riderHairColor: Color {
        switch save.look.hairColor {
        case .brown: return Color(uiColor: Theme.hairBrown)
        case .black: return Color(uiColor: Theme.hairBlack)
        case .blonde: return Color(uiColor: Theme.hairBlonde)
        case .auburn: return Color(uiColor: Theme.hairAuburn)
        case .gray: return Color(uiColor: Theme.hairGray)
        }
    }

    var body: some View {
        ZStack {
            sceneBackground.ignoresSafeArea()

            if stage3D != nil {
                OpeningApartment3DView(apartment: apartment3D)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }

            if densifyLoad.isActive && stage3D != nil {
                VStack(spacing: 8) {
                    ProgressView(value: densifyLoad.progress)
                        .progressViewStyle(.linear)
                        .frame(maxWidth: 200)
                    Text(densifyLoad.label)
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 12))
                .padding(.top, 48)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .allowsHitTesting(false)
            }

            Group {
                switch beat {
                case .nycIntro, .memoryVideo, .ninaLine, .missHay:
                    Color.clear
                case .momRing, .callSit, .callPassed, .callOh, .callCowgirl, .callFarm, .callHorse, .callMe, .callPhotos:
                    Color.clear
                case .photoShow, .photoMess, .photoBringBack, .photoComing:
                    ZStack {
                        Color.black.opacity(0.38).ignoresSafeArea()
                        photoScene
                    }
                case .driveCity, .driveHills, .driveHello, .driveArrive:
                    driveScene
                case .ranchGate:
                    ranchArrivalScene
                }
            }
            .allowsHitTesting(false)

            // Subtitles only — spacer never steals Answer taps.
            if beat != .momRing, let line = currentLine {
                VStack {
                    Spacer().allowsHitTesting(false)
                    subtitleBar(speaker: line.0, text: line.1)
                        .padding(.horizontal, 18)
                        .padding(.bottom, 32)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .onTapGesture { advance() }
                }
            }

            // Mom call above scenes so Answer always receives touches.
            if beat == .momRing {
                callOverlay
            }

            // NYC title card (storyboard beat 0) — top band only; dialog owns the copy.
            if beat == .nycIntro {
                VStack {
                    VStack(spacing: 6) {
                        Image(systemName: "building.2.fill")
                            .font(SafeUIFont.system(size: 26, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.78))
                        Text("NEW YORK CITY")
                            .font(SafeUIFont.custom("AvenirNext-Bold", size: 30))
                            .safeTracking(3.2)
                            .foregroundStyle(.white)
                        Text("dawn")
                            .font(SafeUIFont.custom("AvenirNext-Medium", size: 16))
                            .safeTracking(4.0)
                            .foregroundStyle(.white.opacity(0.78))
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 14)
                    .background(Color.black.opacity(0.38), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .shadow(color: .black.opacity(0.45), radius: 8, y: 2)
                    .padding(.top, 56)
                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .transition(.opacity)
                .allowsHitTesting(false)
            }

            // Phone memory — recording badge (memoryVideo).
            if beat == .memoryVideo {
                HStack(spacing: 8) {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 10, height: 10)
                    Text("PLAYING · AGE 5 LESSON · Nina")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 14))
                        .safeTracking(1.3)
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.59))
                .clipShape(Capsule())
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -110)
            }

            // Nina's line freeze-frame cue.
            if beat == .ninaLine {
                VStack(spacing: 5) {
                    Text("GREAT-GRANDMA NINA · 98")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 14))
                        .safeTracking(2.5)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text("“Heels down, sweetheart!”")
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 18))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 11)
                .background(Color.black.opacity(0.52))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -100)
            }

            // Memory pull-back — hay scent cue (missHay).
            if beat == .missHay {
                VStack(spacing: 7) {
                    Image(systemName: "leaf.fill")
                        .font(SafeUIFont.system(size: 23))
                        .foregroundStyle(Color(red: 0.82, green: 0.72, blue: 0.35))
                    Text("smell of hay… · home")
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 27))
                        .foregroundStyle(Color(red: 0.95, green: 0.90, blue: 0.70))
                    Text("Nina's laugh still in the clip · soft")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 12))
                        .foregroundStyle(.white.opacity(0.65))
                    Text("replay · memory · soft")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 14))
                        .safeTracking(1.1)
                        .foregroundStyle(.white.opacity(0.4))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.46))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -90)
            }

            // Mom photos chapter.
            if beat == .photoComing {
                VStack(spacing: 7) {
                    Text("I'M MOVING · today")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 34))
                        .safeTracking(3.53)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70))
                    Text("boxes packed · hatchback downstairs · go")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 24))
                        .foregroundStyle(.white.opacity(0.75))
                    Text("keys · coffee · goodbye city · go")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 11))
                        .safeTracking(0.9)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70).opacity(0.7))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.50))
                .clipShape(Capsule())
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -130)
            }

            if beat == .photoShow {
                VStack(spacing: 4) {
                    Text("MOM SENT 2 PHOTOS")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 17))
                        .safeTracking(2.9)
                        .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))
                    Text("Then vs Now — \(save.farmName)")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 15))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.44))
                .clipShape(Capsule())
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -120)
            }

            if beat == .photoMess {
                VStack(spacing: 5) {
                    Text("NOW · ranch")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 25))
                        .safeTracking(4.3)
                        .foregroundStyle(Color(red: 0.90, green: 0.55, blue: 0.40))
                    Text("barn lost its red · yard's a mess · fix")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 13))
                        .foregroundStyle(.white.opacity(0.8))
                    Text("restore · paint · love · begin")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 10))
                        .safeTracking(0.9)
                        .foregroundStyle(Color(red: 0.90, green: 0.55, blue: 0.40).opacity(0.75))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.52))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -120)
            }

            if beat == .photoBringBack {
                VStack(spacing: 5) {
                    Text("NINA KNEW · always")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 24))
                        .safeTracking(3.2)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text("you'd be the one to bring it back · yes")
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 14))
                        .foregroundStyle(.white)
                    Text("heels down · heart open · go")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 10))
                        .safeTracking(0.9)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55).opacity(0.7))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color(red: 0.35, green: 0.28, blue: 0.18).opacity(0.90))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -120)
            }

            if beat == .driveArrive {
                VStack(spacing: 8) {
                    Image(systemName: "building.2.fill")
                        .font(SafeUIFont.system(size: 23, weight: .semibold))
                        .foregroundStyle(Color(red: 0.90, green: 0.86, blue: 0.70).opacity(0.85))
                        .padding(.bottom, 2)
                    Text("ARRIVING · barn")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 34))
                        .safeTracking(3.63)
                        .foregroundStyle(Color(red: 0.90, green: 0.86, blue: 0.70))
                    Text("weathered barn ahead · \(save.farmName) · next")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 27))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.48))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -100)
            }

            // Drive chapter card.
            if beat == .driveCity {
                VStack(spacing: 10) {
                    Image(systemName: "car.fill")
                        .font(SafeUIFont.system(size: 28, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.75))
                    Text("TWO WEEKS LATER · road")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 28))
                        .safeTracking(4.2)
                        .foregroundStyle(.white)
                    Text("Leaving the city · packed")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 27))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .shadow(color: .black.opacity(0.48), radius: 12, y: 2)
                .transition(.opacity)
                .allowsHitTesting(false)
            }

            if beat == .driveHills {
                VStack(spacing: 8) {
                    Image(systemName: "leaf.fill")
                        .font(SafeUIFont.system(size: 33, weight: .semibold))
                        .foregroundStyle(Color(red: 0.95, green: 0.55, blue: 0.28).opacity(0.9))
                        .padding(.bottom, 1)
                    Text("UPSTATE · fall")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 28))
                        .safeTracking(4.3)
                        .foregroundStyle(Color(red: 0.95, green: 0.78, blue: 0.42))
                    Text("hills turn gold and red · autumn")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 15))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.44))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -100)
            }

            if beat == .driveHello {
                VStack(spacing: 8) {
                    Image(systemName: "mountain.2.fill")
                        .font(SafeUIFont.system(size: 27, weight: .semibold))
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70).opacity(0.8))
                        .padding(.bottom, 1)
                    Text("NINA'S HILLS · upstate")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 23))
                        .safeTracking(3.1)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70))
                    Text("road turns toward \(save.farmName) · hills")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 16))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.44))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -100)
            }

            // Ranch gate welcome — prologue lands into morning care loop.
            if beat == .ranchGate {
                VStack(spacing: 13) {
                    Text("DAY 1 · 7:00 AM · open")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 18))
                        .safeTracking(3.1)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70))
                    Text("golden hour · cool dew · hush")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 15))
                        .safeTracking(1.8)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70).opacity(0.75))
                    HStack(spacing: 10) {
                        Image(systemName: "door.left.hand.open")
                            .font(SafeUIFont.system(size: 27))
                            .foregroundStyle(Color(red: 0.90, green: 0.86, blue: 0.70))
                        Text("gate open · welcome")
                            .font(SafeUIFont.custom("AvenirNext-Medium", size: 18))
                            .foregroundStyle(.white.opacity(0.75))
                    }
                    Text("WELCOME HOME · ranch")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 34))
                        .safeTracking(3.62)
                        .foregroundStyle(Color(red: 0.95, green: 0.92, blue: 0.78))
                    Text(save.farmName)
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 19))
                        .foregroundStyle(.white)
                    Text("\(horseName) is waiting · gate open · morning light · home")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 15))
                        .foregroundStyle(.white.opacity(0.80))
                    Text("Day 1 care starts now · go")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 12))
                        .safeTracking(1.0)
                        .foregroundStyle(Color(red: 0.85, green: 0.92, blue: 0.70).opacity(0.80))
                    HStack(spacing: 9) {
                        ForEach(["house", "barn", "pasture", "well", "orchard"], id: \.self) { label in
                            Text(label)
                                .font(SafeUIFont.custom("AvenirNext-Medium", size: 11))
                                .foregroundStyle(.white.opacity(0.85))
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .background(Color.white.opacity(0.22))
                                .clipShape(Capsule())
                        }
                    }
                    .padding(.top, 2)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color.black.opacity(0.44))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .shadow(color: .black.opacity(0.35), radius: 10, y: 4)
                .transition(.opacity.combined(with: .scale))
                .allowsHitTesting(false)
                .offset(y: -80)
            }

            // Mom call beat fidelity — storyboard cues over the face-cam apt.
            if beat == .callSit {
                VStack(spacing: 7) {
                    Image(systemName: "sofa.fill")
                        .font(SafeUIFont.system(size: 28))
                        .foregroundStyle(Color(red: 0.95, green: 0.72, blue: 0.78))
                    Text("Mom is calling… · sit")
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 26))
                        .foregroundStyle(.white)
                    Text("sit down, sweetheart · soft")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 31))
                        .foregroundStyle(.white.opacity(0.65))
                    Text("FaceTime audio · couch · soft")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 9))
                        .safeTracking(0.8)
                        .foregroundStyle(.white.opacity(0.4))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.46))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -70)
            }

            if beat == .callPassed {
                HStack(spacing: 8) {
                    Image(systemName: "waveform")
                        .foregroundStyle(Color(red: 0.65, green: 0.85, blue: 0.95))
                    Text("on the couch · listening · connected")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 12))
                        .foregroundStyle(.white.opacity(0.85))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.44))
                .clipShape(Capsule())
                .transition(.opacity)
                .allowsHitTesting(false)
                .offset(y: -70)
            }

            if beat == .callOh {
                VStack(spacing: 7) {
                    Image(systemName: "heart.fill")
                        .font(SafeUIFont.system(size: 35))
                        .foregroundStyle(Color(red: 0.95, green: 0.72, blue: 0.78))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Great-Grandma Nina · 98 · video")
                            .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 24))
                            .foregroundStyle(.white.opacity(0.85))
                        Text("VIDEO · heels down · Nina")
                            .font(SafeUIFont.custom("AvenirNext-Medium", size: 11))
                            .safeTracking(0.9)
                            .foregroundStyle(.white.opacity(0.45))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.44))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .transition(.opacity.combined(with: .scale))
                .allowsHitTesting(false)
                .offset(y: -70)
            }

            if beat == .callCowgirl {
                // Childhood pink helmet memory flash
                ZStack {
                    Ellipse()
                        .fill(Color(red: 0.95, green: 0.66, blue: 0.75))
                        .frame(width: 68, height: 44)
                    Capsule()
                        .stroke(Color(red: 0.85, green: 0.45, blue: 0.58), lineWidth: 2.5)
                        .frame(width: 58, height: 22)
                        .offset(y: 2)
                    Text("little cowgirl · ♡ · forever")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 17))
                        .foregroundStyle(Color(red: 0.45, green: 0.22, blue: 0.28))
                        .offset(y: 28)
                }
                .shadow(color: Color(red: 0.95, green: 0.66, blue: 0.75).opacity(0.45), radius: 10)
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -55)
            }

            // Soft will/deed cue when Mom talks about Nina leaving the farm.
            if beat == .callFarm {
                VStack(spacing: 9) {
                    Image(systemName: "envelope.fill")
                        .font(SafeUIFont.system(size: 28))
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text("LAST WILL · Nina")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 19))
                        .safeTracking(3.0)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text("for \(save.playerName) · forever")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 11))
                        .foregroundStyle(.white.opacity(0.8))
                    Text("Nina left the deed · you")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 12))
                        .safeTracking(0.8)
                        .foregroundStyle(.white.opacity(0.45))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(Color.black.opacity(0.50))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(Color(red: 0.95, green: 0.88, blue: 0.55).opacity(0.35), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .shadow(color: Color(red: 0.95, green: 0.82, blue: 0.4).opacity(0.45), radius: 10)
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -55)
            }

            // Inheritance beat — soft gold title card (storyboard 03).
            if beat == .callHorse {
                VStack(spacing: 7) {
                    Image(systemName: "house.and.flag.fill")
                        .font(SafeUIFont.system(size: 33))
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text("THE FARM · yours")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 34))
                        .safeTracking(3.7)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                    Text(save.farmName)
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 15))
                        .foregroundStyle(.white.opacity(0.9))
                    Text("deed · barns · pasture · house · yours")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 13))
                        .foregroundStyle(.white.opacity(0.55))
                    Text("yours now · Day 1 waits · ready")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 9))
                        .safeTracking(0.8)
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55).opacity(0.65))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(Color.black.opacity(0.50))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .shadow(color: Color(red: 0.95, green: 0.82, blue: 0.4).opacity(0.35), radius: 12)
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -40)
            }

            // Morgan waiting in the barn.
            if beat == .callMe {
                VStack(spacing: 9) {
                    ZStack {
                        // Soft Morgan silhouette
                        Capsule()
                            .fill(morganCoatColor)
                            .frame(width: 68, height: 30)
                        Circle()
                            .fill(morganCoatColor)
                            .frame(width: 24, height: 24)
                            .offset(x: 30, y: -11)
                        Capsule()
                            .fill(Color(red: 0.22, green: 0.18, blue: 0.14))
                            .frame(width: 30, height: 8)
                            .offset(y: -13)
                    }
                    Text(horseName)
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 17))
                        .foregroundStyle(.white)
                    Text("\(horseColor) Morgan \(horseSex) · barn stall · home")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 14))
                        .foregroundStyle(.white.opacity(0.7))
                    Text("waiting for you · stall")
                        .font(SafeUIFont.custom("AvenirNext-Medium", size: 9))
                        .safeTracking(0.8)
                        .foregroundStyle(.white.opacity(0.45))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(Color.black.opacity(0.52))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -48)
            }

            // Photos incoming teaser.
            if beat == .callPhotos {
                HStack(spacing: -12) {
                    ForEach(0..<2, id: \.self) { i in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(red: 0.96, green: 0.94, blue: 0.90))
                            .frame(width: 50, height: 60)
                            .overlay {
                                VStack(spacing: 2) {
                                    Rectangle()
                                        .fill(i == 0
                                              ? Color(red: 0.68, green: 0.22, blue: 0.22)
                                              : Color(red: 0.56, green: 0.44, blue: 0.36))
                                        .frame(height: 28)
                                        .padding(4)
                                    Text(i == 0 ? "Then · NYC · keep" : "Now · ranch · keep")
                                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 8))
                                        .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.22))
                                }
                            }
                            .rotationEffect(.degrees(i == 0 ? -10 : 10))
                            .shadow(color: .black.opacity(0.30), radius: 5, y: 2)
                    }
                }
                .overlay(alignment: .topTrailing) {
                    Text("2♥")
                        .font(SafeUIFont.custom("AvenirNext-Bold", size: 10))
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(Color(red: 0.82, green: 0.28, blue: 0.28))
                        .clipShape(Circle())
                        .offset(x: 10, y: -10)
                }
                .transition(.scale.combined(with: .opacity))
                .allowsHitTesting(false)
                .offset(y: -50)
            }

            // Skip always on top and tappable (browser parity).
            VStack {
                HStack {
                    Spacer()
                    Button("Skip  ››") { finish() }
                        .font(SafeUIFont.custom("AvenirNext-DemiBold", size: 15))
                        .safeTracking(0.9)
                        .foregroundStyle(.white.opacity(0.95))
                        .padding(.horizontal, 16).padding(.vertical, 9)
                        .background(
                            LinearGradient(
                                colors: [Color.black.opacity(0.50), Color.black.opacity(0.32)],
                                startPoint: .top, endPoint: .bottom
                            )
                        )
                        .overlay(Capsule().stroke(Color.white.opacity(0.22), lineWidth: 1))
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.25), radius: 4, y: 2)
                        .buttonStyle(.plain)
                }
                .padding(.top, 12)
                .padding(.trailing, 16)
                Spacer().allowsHitTesting(false)
            }

            if fadeOut {
                ZStack {
                    Color.black.opacity(0.90).ignoresSafeArea()
                    VStack(spacing: 8) {
                        Text(save.farmName)
                            .font(SafeUIFont.custom("AvenirNext-Bold", size: 22))
                            .foregroundStyle(Color(red: 0.95, green: 0.90, blue: 0.70))
                        Text("arriving…")
                            .font(SafeUIFont.custom("AvenirNext-Medium", size: 13))
                            .foregroundStyle(.white.opacity(0.55))
                    }
                }
                .transition(.opacity)
                .allowsHitTesting(false)
            }
        }
        .animation(.easeInOut(duration: 0.45), value: beat)
        .onAppear {
            syncApartment3D(animated: false)
            scheduleAdvance()
        }
        .onDisappear { autoTask?.cancel() }
        .onChange(of: beat) { _, _ in
            syncApartment3D(animated: true)
            scheduleAdvance()
        }
        .onChange(of: callAnswered) { _, _ in syncApartment3D(animated: true) }
    }

    // MARK: Dialogue

    private var currentLine: (String, String)? {
        switch beat {
        case .nycIntro: return ("", "New York City. One apartment, one pink phone, and a farm I can't stop missing — not tonight.")
        case .memoryVideo: return ("", "An old video on my phone: me at five, on the brown lesson horse at Great-Grandma Nina's farm — heels already finding home.")
        case .ninaLine: return ("Great-Grandma Nina (video)", "Heels down, sweetheart! Look at you go — that's my cowgirl!")
        case .missHay: return ("", "I watch it whenever I miss the smell of hay — and Nina's laugh in the clip.")
        case .momRing: return nil
        case .callSit: return ("Mom", "Hi sweetheart — it's Mom. Are you sitting down? Take a breath.")
        case .callPassed: return (save.playerName, "I'm on the couch. Mom, what's wrong? Just say it.")
        case .callOh: return ("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep — no pain.")
        case .callCowgirl: return (save.playerName, "Oh, Mom… I can't believe it.")
        case .callFarm: return ("Mom", "She was ninety-eight, and she talked about you right up to the end. Her little cowgirl in the pink helmet — always.")
        case .callHorse: return ("Mom", "Honey… she left you the farm. \(save.farmName). All of it — barns, house, land.")
        case .callMe: return ("Mom", "And \(horseName), her \(horseColor) Morgan \(horseSex), is still in the barn. Waiting for you — every morning.")
        case .callPhotos: return (save.playerName, "Me? The whole farm? Nina trusted me with it?")
        case .photoShow: return ("Mom", "I'm sending you some pictures. It isn't quite how you remember it — then and now.")
        case .photoMess: return ("Mom", "The barn lost its red, and the yard's a mess since her knees gave out — it needs you.")
        case .photoBringBack: return ("Mom", "But Nina always said you'd be the one to bring it back — heels down, heart first.")
        case .photoComing: return (save.playerName, "Then I'm coming home, Mom. I'm moving to the farm — starting today.")
        case .driveCity: return ("", "Two weeks later. One car, three boxes, and a whole new life packed tight.")
        case .driveHills: return ("", "The city shrinks in the mirror. The hills turn gold and red — autumn taking over.")
        case .driveHello: return ("", "Goodbye, city. Hello, upstate — the road turns toward Nina's hills and home.")
        case .driveArrive: return ("", "Next stop: \(save.farmName). There's the weathered barn — and the gate.")
        case .ranchGate: return ("", "Morning light on gravel. The gate swings open — \(save.farmName) is waiting. Day 1 begins.")
        }
    }

    private var dwellMs: UInt64 {
        switch beat {
        case .nycIntro: return 12_672_440
        case .memoryVideo: return 12_674_240
        case .ninaLine: return 12_672_840
        case .missHay: return 12_672_040
        case .momRing: return 12_675_920
        case .callSit, .callPassed: return 12_670_680
        case .callOh: return 12_671_920
        case .callCowgirl: return 12_670_520
        case .callFarm: return 12_672_520
        case .callHorse: return 12_671_720
        case .callMe: return 12_671_920
        case .callPhotos: return 12_670_720
        case .photoShow: return 12_671_400
        case .photoMess: return 12_671_720
        case .photoBringBack: return 12_671_920
        case .photoComing: return 12_671_520
        case .driveCity: return 12_672_320
        case .driveHills: return 12_671_920
        case .driveHello, .driveArrive: return 12_671_040
        case .ranchGate: return 12_672_320
        }
    }

    private func scheduleAdvance() {
        autoTask?.cancel()
        let wait = dwellMs
        let current = beat
        autoTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: wait * 1_000_000)
            guard !Task.isCancelled, beat == current else { return }
            if beat == .momRing {
                // Auto-pick up if Steve doesn't tap — never leave the ring stuck.
                if !callAnswered { callAnswered = true }
                advance()
            } else {
                advance()
            }
        }
        if beat == .momRing {
            ringPulse = true
        }
    }

    private func answerCall() {
        guard beat == .momRing, !callAnswered else { return }
        autoTask?.cancel()
        callAnswered = true
        ringPulse = false
        // Brief "connected" hold so the Answer beat reads (browser hangs up ring first).
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 6_334_680_000_000)
            guard !Task.isCancelled, beat == .momRing else { return }
            advance()
        }
    }

    private func advance() {
        guard let idx = OpeningBeat.allCases.firstIndex(of: beat) else { return }
        if idx >= OpeningBeat.allCases.count - 1 {
            finish()
            return
        }
        if beat == .missHay {
            withAnimation { beat = .momRing }
            return
        }
        if beat == .callPhotos {
            withAnimation { beat = .photoShow }
            return
        }
        if beat == .photoComing {
            withAnimation { fadeOut = true }
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 6_334_680_000_000)
                fadeOut = false
                withAnimation { beat = .driveCity }
            }
            return
        }
        if beat == .driveArrive {
            withAnimation { fadeOut = true }
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 6_334_600_000_000)
                fadeOut = false
                withAnimation { beat = .ranchGate }
            }
            return
        }
        withAnimation { beat = OpeningBeat.allCases[idx + 1] }
    }

    private func finish() {
        guard !finishing else { return }
        finishing = true
        autoTask?.cancel()
        withAnimation { fadeOut = true }
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 6_334_600_000_000)
            var s = save
            s.introDone = true
            // Farm arrives weathered (Mom's photos) until the player restores it.
            s.weathered = max(s.weathered, 0.88)
            s.discover(.house)
            s.discover(.barn)
            s.discover(.pasture)
            s.discover(.lawn)
            s.discover(.washRack)
            s.discover(.well) // free well water (game-design-42 §13)
            s.discover(.gardenPlots) // on-property plot visible from the gate
            s.discover(.orchard) // apple trees along the lane
            // Arrive morning of day 1 at the ranch (prologue ends → wake-and-care loop).
            s.clock.hour = 7
            s.clock.realAccum = 0
            s.touchPlayed()
            s.save()
            onFinished(s)
        }
    }

    private func subtitleBar(speaker: String, text: String) -> some View {
        let isMom = speaker.hasPrefix("Mom")
        let isNina = speaker.contains("Nina")
        let speakerColor: Color = {
            if isMom { return Color(red: 0.95, green: 0.72, blue: 0.78) }
            if isNina { return Color(red: 0.85, green: 0.78, blue: 0.55) }
            if !speaker.isEmpty { return Color(red: 0.65, green: 0.85, blue: 0.95) } // player
            return Color(red: 0.95, green: 0.82, blue: 0.55)
        }()
        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                if !speaker.isEmpty {
                    HStack(spacing: 5) {
                        if isMom {
                            Image(systemName: "phone.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(speakerColor)
                        }
                        Text(speaker)
                            .font(.custom("AvenirNext-DemiBold", size: 20))
                            .foregroundStyle(speakerColor)
                    }
                }
                Spacer(minLength: 8)
                Text("tap ▸ next")
                    .font(.custom("AvenirNext-Medium", size: 23))
                    .foregroundStyle(.white.opacity(0.72))
            }
            Text(text)
                .font(.custom("AvenirNext-Medium", size: 23))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
            // Phase pips: NYC → Call → Photos → Drive → Ranch
            HStack(spacing: 9) {
                ForEach(Array(["NYC", "Call", "Pics", "Drive", "Gate"].enumerated()), id: \.offset) { i, label in
                    let on: Bool = {
                        switch i {
                        case 0: return [.nycIntro, .memoryVideo, .ninaLine, .missHay].contains(beat)
                        case 1: return onCallBeats
                        case 2: return [.photoShow, .photoMess, .photoBringBack, .photoComing].contains(beat)
                        case 3: return [.driveCity, .driveHills, .driveHello, .driveArrive].contains(beat)
                        default: return beat == .ranchGate
                        }
                    }()
                    VStack(spacing: 2) {
                        Capsule()
                            .fill(on ? speakerColor : Color.white.opacity(0.36))
                            .frame(width: on ? 30 : 14, height: 7)
                        Text(label)
                            .font(.custom("AvenirNext-Medium", size: 14))
                            .foregroundStyle(on ? speakerColor.opacity(0.9) : Color.white.opacity(0.46))
                    }
                }
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(19)
        .padding(.leading, 8)
        .background(
            ZStack(alignment: .leading) {
                LinearGradient(
                    colors: [Color.black.opacity(0.70), Color(red: 0.10, green: 0.10, blue: 0.16).opacity(0.80)],
                    startPoint: .leading, endPoint: .trailing
                )
                RoundedRectangle(cornerRadius: 2)
                    .fill(speakerColor.opacity(0.9))
                    .frame(width: 5)
                    .padding(.vertical, 10)
                    .padding(.leading, 6)
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(speakerColor.opacity(0.22), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .shadow(color: .black.opacity(0.25), radius: 8, y: 3)
    }

    // MARK: Scenes

    private var sceneBackground: some View {
        Group {
            switch beat {
            case .driveCity:
                ZStack(alignment: .topTrailing) {
                    LinearGradient(
                        colors: [Color(red: 0.42, green: 0.55, blue: 0.82), Color(red: 0.72, green: 0.68, blue: 0.55), Color(red: 0.55, green: 0.48, blue: 0.38)],
                        startPoint: .top, endPoint: .bottom
                    )
                    // Soft dusk moon
                    Circle()
                        .fill(Color(red: 0.95, green: 0.92, blue: 0.82).opacity(0.55))
                        .frame(width: 28, height: 28)
                        .blur(radius: 1)
                        .padding(.top, 36)
                        .padding(.trailing, 40)
                    // Soft early stars
                    ForEach(0..<6, id: \.self) { i in
                        Circle()
                            .fill(Color.white.opacity(0.35))
                            .frame(width: 2, height: 2)
                            .offset(x: CGFloat(-40 - i * 28), y: CGFloat(28 + (i % 3) * 12))
                    }
                    .padding(.top, 24)
                    .padding(.trailing, 24)
                }
            case .driveHills:
                // world-map-render: soft sky → warm autumn hills (no cartoon orange wash)
                LinearGradient(
                    colors: [Color(red: 0.52, green: 0.72, blue: 0.90), Color(red: 0.70, green: 0.78, blue: 0.55), Color(red: 0.42, green: 0.58, blue: 0.32)],
                    startPoint: .top, endPoint: .bottom
                )
            case .driveHello, .driveArrive:
                LinearGradient(
                    colors: [Color(red: 0.55, green: 0.75, blue: 0.92), Color(red: 0.78, green: 0.86, blue: 0.55), Color(red: 0.38, green: 0.58, blue: 0.30)],
                    startPoint: .top, endPoint: .bottom
                )
            case .ranchGate:
                // Emerald meadow sky + dry matte turf (map art bar)
                LinearGradient(
                    colors: [Color(red: 0.58, green: 0.78, blue: 0.94), Color(red: 0.72, green: 0.88, blue: 0.58), Color(red: 0.32, green: 0.55, blue: 0.28)],
                    startPoint: .top, endPoint: .bottom
                )
            case .photoShow, .photoMess, .photoBringBack, .photoComing:
                LinearGradient(
                    colors: [Color(red: 0.16, green: 0.18, blue: 0.28), Color(red: 0.28, green: 0.26, blue: 0.34)],
                    startPoint: .top, endPoint: .bottom
                )
            default:
                LinearGradient(
                    colors: [Color(red: 0.10, green: 0.10, blue: 0.18), Color(red: 0.28, green: 0.18, blue: 0.28)],
                    startPoint: .top, endPoint: .bottom
                )
            }
        }
    }

    private func nycApartmentScene(showingPhone: Bool) -> some View {
        GeometryReader { geo in
            let focus = phoneFocus
            let phoneX = geo.size.width * (beat == .nycIntro ? 0.52 : 0.56)
            let phoneY = geo.size.height * (beat == .nycIntro ? 0.58 : 0.48)
            let faceCam = onCallBeats
            ZStack(alignment: .bottom) {
                // Room walls / floor
                VStack(spacing: 0) {
                    ZStack {
                        // Warm ranch-neutral plaster (map bar — avoid pink toy cream)
                        Color(red: 0.93, green: 0.90, blue: 0.84)
                        skylineWindow
                            .frame(height: geo.size.height * 0.42)
                            .padding(.top, geo.size.height * 0.08)
                            .padding(.horizontal, 18)
                            .opacity(faceCam ? 0.35 : (beat == .nycIntro ? 1 : 0.55))
                    }
                    .frame(height: geo.size.height * (faceCam ? 0.48 : 0.55))
                    ZStack {
                        Color(red: 0.58, green: 0.46, blue: 0.32) // earth floor like map dirt paths
                        // Soft floorboard seams
                        VStack(spacing: geo.size.height * 0.035) {
                            ForEach(0..<8, id: \.self) { _ in
                                Rectangle()
                                    .fill(Color.black.opacity(0.06))
                                    .frame(height: 1)
                            }
                        }
                        .padding(.horizontal, 8)
                    }
                    .frame(maxHeight: .infinity)
                }

                // Rug + coffee table (browser apt parity)
                ZStack {
                    Ellipse()
                        .fill(
                            RadialGradient(
                                colors: [Color(red: 0.78, green: 0.52, blue: 0.40), Color(red: 0.62, green: 0.40, blue: 0.32)],
                                center: .center, startRadius: 4, endRadius: 90
                            )
                        )
                        .frame(width: geo.size.width * 0.44, height: 74)
                    // Soft fringe ticks
                    HStack(spacing: 5) {
                        ForEach(0..<12, id: \.self) { _ in
                            Capsule().fill(Color(red: 0.72, green: 0.48, blue: 0.38).opacity(0.7)).frame(width: 2, height: 8)
                        }
                    }
                    .offset(y: 38)
                }
                .position(x: geo.size.width * 0.55, y: geo.size.height * 0.72)
                RoundedRectangle(cornerRadius: 40)
                    .fill(Color(red: 0.78, green: 0.68, blue: 0.52).opacity(0.95)) // warm wood (map neutrals)
                    .frame(width: 70, height: 12)
                    .overlay(alignment: .topTrailing) {
                        Capsule()
                            .fill(Color(red: 0.95, green: 0.72, blue: 0.78))
                            .frame(width: 14, height: 18)
                            .offset(x: -10, y: -16)
                    }
                    .overlay(alignment: .topLeading) {
                        // Stacked paperbacks (apt life)
                        VStack(spacing: 1) {
                            RoundedRectangle(cornerRadius: 1).fill(Color(red: 0.55, green: 0.28, blue: 0.28)).frame(width: 18, height: 4)
                            RoundedRectangle(cornerRadius: 1).fill(Color(red: 0.28, green: 0.42, blue: 0.55)).frame(width: 16, height: 4)
                            RoundedRectangle(cornerRadius: 1).fill(Color(red: 0.42, green: 0.55, blue: 0.32)).frame(width: 17, height: 4)
                        }
                        .offset(x: 8, y: -14)
                    }
                    .overlay(alignment: .bottomTrailing) {
                        // Soft coffee mug
                        ZStack(alignment: .trailing) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.92, green: 0.90, blue: 0.86))
                                .frame(width: 12, height: 11)
                            Capsule()
                                .stroke(Color(red: 0.75, green: 0.72, blue: 0.68), lineWidth: 1.5)
                                .frame(width: 6, height: 6)
                                .offset(x: 4)
                        }
                        .offset(x: -6, y: -10)
                    }
                    .overlay {
                        // Skyline reflection on the glass tabletop.
                        LinearGradient(
                            colors: [Color(red: 0.85, green: 0.42, blue: 0.48).opacity(0.25), Color.clear],
                            startPoint: .top, endPoint: .bottom
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 40))
                    }
                    .position(x: geo.size.width * 0.52, y: geo.size.height * 0.68)

                // Windowsill plant by the skyline.
                if !faceCam {
                    VStack(spacing: 0) {
                        Ellipse()
                            .fill(Color(red: 0.28, green: 0.55, blue: 0.32))
                            .frame(width: 22, height: 14)
                        Ellipse()
                            .fill(Color(red: 0.32, green: 0.58, blue: 0.34))
                            .frame(width: 16, height: 10)
                            .offset(y: -4)
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0.72, green: 0.42, blue: 0.32))
                            .frame(width: 14, height: 12)
                    }
                    .position(x: geo.size.width * 0.78, y: geo.size.height * 0.42)
                    .opacity(0.9)
                    // Soft pigeon on the sill
                    Ellipse()
                        .fill(Color(red: 0.55, green: 0.55, blue: 0.58))
                        .frame(width: 14, height: 8)
                        .overlay(alignment: .trailing) {
                            Circle().fill(Color(red: 0.55, green: 0.55, blue: 0.58)).frame(width: 7, height: 7).offset(x: 3)
                        }
                        .position(x: geo.size.width * 0.70, y: geo.size.height * 0.445)
                        .opacity(beat == .nycIntro ? 0.9 : 0.45)
                }

                // Childhood pink helmet on the table (storyboard OTS — memory of Nina).
                if [.nycIntro, .memoryVideo, .ninaLine, .missHay].contains(beat) {
                    ZStack {
                        Ellipse()
                            .fill(Color(red: 0.95, green: 0.66, blue: 0.75))
                            .frame(width: 34, height: 18)
                        Capsule()
                            .stroke(Color(red: 0.85, green: 0.45, blue: 0.58), lineWidth: 2)
                            .frame(width: 28, height: 10)
                            .offset(y: 2)
                        // Soft chin strap
                        Capsule()
                            .fill(Color(red: 0.85, green: 0.45, blue: 0.58).opacity(0.7))
                            .frame(width: 2, height: 10)
                            .offset(x: -12, y: 6)
                        Capsule()
                            .fill(Color(red: 0.85, green: 0.45, blue: 0.58).opacity(0.7))
                            .frame(width: 2, height: 10)
                            .offset(x: 12, y: 6)
                    }
                    .rotationEffect(.degrees(-12))
                    .position(x: geo.size.width * 0.38, y: geo.size.height * 0.66)
                    .transition(.opacity)
                }

                // Soft kitchen fridge silhouette (apt depth).
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(red: 0.78, green: 0.82, blue: 0.86).opacity(0.85))
                    .frame(width: 42, height: 90)
                    .overlay(alignment: .trailing) {
                        Capsule().fill(Color(red: 0.55, green: 0.58, blue: 0.62)).frame(width: 3, height: 18).padding(.trailing, 6)
                    }
                    .overlay(alignment: .top) {
                        Rectangle().fill(Color.black.opacity(0.08)).frame(height: 1).padding(.top, 36)
                    }
                    .overlay(alignment: .topLeading) {
                        // Soft farm photo magnet
                        RoundedRectangle(cornerRadius: 1)
                            .fill(Color(red: 0.68, green: 0.22, blue: 0.22))
                            .frame(width: 12, height: 10)
                            .padding(6)
                    }
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(Color(red: 0.95, green: 0.82, blue: 0.35))
                            .frame(width: 7, height: 7)
                            .padding(8)
                    }
                    .position(x: geo.size.width * 0.08, y: geo.size.height * 0.58)

                // Framed Then-barn photo on the wall (memory foreshadow).
                if !faceCam {
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0.45, green: 0.32, blue: 0.22))
                            .frame(width: 44, height: 36)
                        RoundedRectangle(cornerRadius: 1)
                            .fill(Color(red: 0.55, green: 0.78, blue: 0.95))
                            .frame(width: 36, height: 26)
                            .overlay {
                                VStack(spacing: 0) {
                                    Rectangle().fill(Color(red: 0.68, green: 0.22, blue: 0.22)).frame(width: 18, height: 10)
                                    Rectangle().fill(Color(red: 0.34, green: 0.58, blue: 0.28)).frame(height: 8)
                                }
                            }
                    }
                    .rotationEffect(.degrees(-4))
                    .position(x: geo.size.width * 0.88, y: geo.size.height * 0.28)
                    .opacity(beat == .nycIntro ? 1 : 0.55)
                }

                // Floor lamp glow
                VStack(spacing: 0) {
                    TrapezoidLampShade()
                        .fill(Color(red: 1.0, green: 0.94, blue: 0.82))
                        .frame(width: 38, height: 24)
                        .shadow(color: Color(red: 1.0, green: 0.88, blue: 0.55).opacity(0.55), radius: 12)
                    Rectangle()
                        .fill(Color(red: 0.22, green: 0.22, blue: 0.22))
                        .frame(width: 3, height: 72)
                    Ellipse()
                        .fill(Color(red: 0.28, green: 0.28, blue: 0.30))
                        .frame(width: 18, height: 6)
                }
                .position(x: geo.size.width * 0.18, y: geo.size.height * 0.52)

                // OTS couch: rider on couch holding pink phone (B25).
                HStack(alignment: .bottom, spacing: 0) {
                    couchBlock(faceCamera: faceCam)
                        .frame(width: min(faceCam ? 260 : 200, geo.size.width * (faceCam ? 0.55 : 0.42)), height: faceCam ? 150 : 110)
                        .opacity(beat == .memoryVideo || beat == .ninaLine ? 0.35 : 1)
                        .scaleEffect(faceCam ? 1.25 : 1.0, anchor: .bottomLeading)
                    Spacer(minLength: 0)
                }
                .padding(.leading, faceCam ? geo.size.width * 0.22 : 16)
                .padding(.bottom, geo.size.height * (faceCam ? 0.22 : 0.16))

                if showingPhone {
                    phoneWithMemory
                        .scaleEffect(focus)
                        .scaleEffect(beat == .missHay ? (ringPulse ? 1.03 : 1.0) : 1.0)
                        .position(x: phoneX, y: phoneY)
                        .animation(.easeInOut(duration: 0.55), value: focus)
                        .animation(.easeInOut(duration: 0.4).repeatForever(autoreverses: true), value: ringPulse)
                        .transition(.opacity.combined(with: .scale))
                        .onAppear {
                            if beat == .missHay { ringPulse = true }
                        }
                }

                // Ringing pink phone on table during Mom's call (before Answer).
                if beat == .momRing {
                    ForEach(0..<3, id: \.self) { i in
                        Circle()
                            .stroke(Color(red: 0.95, green: 0.66, blue: 0.75).opacity(ringPulse ? 0.35 - Double(i) * 0.1 : 0.15), lineWidth: 2)
                            .frame(width: CGFloat(50 + i * 28), height: CGFloat(50 + i * 28))
                            .scaleEffect(ringPulse ? 1.08 : 0.95)
                            .position(x: geo.size.width * 0.52, y: geo.size.height * 0.64)
                    }
                    phoneShell(compact: true)
                        .scaleEffect(ringPulse ? 1.06 : 1.0)
                        .position(x: geo.size.width * 0.52, y: geo.size.height * 0.64)
                }

                // On-call: phone held to ear (browser aptFrame after Answer).
                if onCallBeats && beat != .momRing {
                    phoneShell(compact: true)
                        .rotationEffect(.degrees(-55))
                        .position(x: geo.size.width * (faceCam ? 0.62 : 0.48), y: geo.size.height * 0.42)
                }

                Circle()
                    .fill(Color(red: 1.0, green: 0.92, blue: 0.75).opacity(faceCam ? 0.55 : 0.35))
                    .frame(width: faceCam ? 180 : 120, height: faceCam ? 180 : 120)
                    .blur(radius: 30)
                    .position(x: geo.size.width * 0.22, y: geo.size.height * 0.38)

                // Dust motes in the lamp cone.
                TimelineView(.animation(minimumInterval: 1 / 15)) { timeline in
                    let t = timeline.date.timeIntervalSinceReferenceDate
                    Canvas { ctx, size in
                        for i in 0..<16 {
                            let x = size.width * (0.10 + 0.10 * sin(t * 0.35 + Double(i) * 0.7))
                            let y = size.height * (0.26 + 0.24 * CGFloat((t * 0.09 + Double(i) * 0.13).truncatingRemainder(dividingBy: 1)))
                            let s = 1.8 + CGFloat(i % 3)
                            let a = 0.22 + 0.2 * abs(sin(t * 1.4 + Double(i)))
                            ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: s, height: s)), with: .color(Color(red: 1.0, green: 0.94, blue: 0.80).opacity(a)))
                        }
                    }
                }
                .allowsHitTesting(false)

                // Warmer lamp wash during Mom's call (serious beat).
                if faceCam {
                    Color(red: 0.55, green: 0.28, blue: 0.22).opacity(0.12)
                        .ignoresSafeArea()
                }

                // Framed farm memory on the wall (brightens when Mom names the inheritance).
                let wallGlow = (beat == .callFarm || beat == .callHorse)
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(red: 0.42, green: 0.72, blue: 0.38).opacity(wallGlow ? 0.55 : 0.28))
                    .overlay {
                        VStack(spacing: 2) {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color(red: 0.72, green: 0.28, blue: 0.24).opacity(wallGlow ? 0.95 : 0.7))
                                .frame(width: 48, height: 28)
                            Capsule().fill(Color.white.opacity(0.5)).frame(width: 40, height: 3)
                        }
                    }
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.5), lineWidth: 2))
                    .frame(width: 90, height: 70)
                    .rotationEffect(.degrees(-6))
                    .shadow(color: wallGlow ? Color(red: 1.0, green: 0.9, blue: 0.5).opacity(0.5) : .clear, radius: 10)
                    .position(x: geo.size.width * 0.78, y: geo.size.height * 0.28)
                    .animation(.easeInOut(duration: 0.4), value: wallGlow)

                // Soft Nina polaroid tucked beside the farm frame.
                VStack(spacing: 3) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(red: 0.92, green: 0.86, blue: 0.78))
                        .frame(width: 36, height: 28)
                        .overlay {
                            VStack(spacing: 1) {
                                Circle().fill(Color(uiColor: Theme.skinLight)).frame(width: 10, height: 10)
                                Capsule().fill(Color(red: 0.85, green: 0.82, blue: 0.78)).frame(width: 14, height: 4)
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color(red: 0.78, green: 0.60, blue: 0.66))
                                    .frame(width: 16, height: 10)
                            }
                        }
                    Text("Nina")
                        .font(.system(size: 7, weight: .medium, design: .rounded))
                        .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.22))
                }
                .padding(4)
                .background(Color(red: 0.97, green: 0.95, blue: 0.90))
                .rotationEffect(.degrees(8))
                .shadow(color: .black.opacity(0.2), radius: 3, y: 1)
                .position(x: geo.size.width * 0.90, y: geo.size.height * 0.34)

                // Evening wall clock (Mom calls after the memory).
                ZStack {
                    Circle()
                        .fill(Color(red: 0.96, green: 0.94, blue: 0.90))
                        .overlay(Circle().stroke(Color(red: 0.45, green: 0.38, blue: 0.32), lineWidth: 2))
                    // Hour hand ~8, minute near 0
                    Capsule().fill(Color(red: 0.25, green: 0.22, blue: 0.20)).frame(width: 2, height: 10).offset(y: -4).rotationEffect(.degrees(60))
                    Capsule().fill(Color(red: 0.25, green: 0.22, blue: 0.20)).frame(width: 1.5, height: 14).offset(y: -6).rotationEffect(.degrees(0))
                    Circle().fill(Color(red: 0.55, green: 0.28, blue: 0.22)).frame(width: 3, height: 3)
                }
                .frame(width: 36, height: 36)
                .position(x: geo.size.width * 0.62, y: geo.size.height * 0.22)

                // Soft windowsill plant under the skyline.
                VStack(spacing: 0) {
                    Capsule()
                        .fill(Color(red: 0.32, green: 0.55, blue: 0.32))
                        .frame(width: 8, height: 16)
                    Ellipse()
                        .fill(Color(red: 0.72, green: 0.42, blue: 0.38))
                        .frame(width: 22, height: 10)
                }
                .position(x: geo.size.width * 0.88, y: geo.size.height * 0.48)
            }
        }
        .allowsHitTesting(false)
    }

    private struct TrapezoidLampShade: Shape {
        func path(in rect: CGRect) -> Path {
            var p = Path()
            p.move(to: CGPoint(x: rect.minX + rect.width * 0.15, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX - rect.width * 0.15, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            p.closeSubpath()
            return p
        }
    }

    private var skylineWindow: some View {
        TimelineView(.animation(minimumInterval: 1 / 20)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            Canvas { ctx, size in
                let grad = Gradient(colors: [
                    Color(red: 0.12, green: 0.12, blue: 0.32),
                    Color(red: 0.78, green: 0.38, blue: 0.48),
                    Color(red: 0.95, green: 0.68, blue: 0.42)
                ])
                ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .linearGradient(grad, startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)))
                // Distant haze band
                ctx.fill(Path(ellipseIn: CGRect(x: -20, y: size.height * 0.35, width: size.width + 40, height: 28)), with: .color(Color.white.opacity(0.06)))
                var x: CGFloat = 0
                var i = 0
                while x < size.width {
                    let w = 16 + CGFloat((i * 19) % 44)
                    let h = size.height * (0.32 + CGFloat((i * 13) % 55) / 95)
                    let by = size.height - h
                    let tone = 0.10 + Double(i % 4) * 0.02
                    ctx.fill(Path(CGRect(x: x, y: by, width: w, height: h)), with: .color(Color(red: tone, green: tone, blue: tone + 0.08)))
                    // Rooftop water tower / antenna on taller buildings
                    if h > size.height * 0.55 && i % 3 == 0 {
                        let tw = min(w * 0.45, 14)
                        ctx.fill(Path(CGRect(x: x + w * 0.3, y: by - 10, width: tw, height: 10)), with: .color(Color(red: 0.35, green: 0.22, blue: 0.18).opacity(0.85)))
                        ctx.fill(Path(ellipseIn: CGRect(x: x + w * 0.28, y: by - 18, width: tw + 4, height: 10)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.22).opacity(0.9)))
                    } else if i % 4 == 1 {
                        ctx.fill(Path(CGRect(x: x + w * 0.5, y: by - 14, width: 1.5, height: 14)), with: .color(Color.white.opacity(0.35)))
                        ctx.fill(Path(ellipseIn: CGRect(x: x + w * 0.5 - 2, y: by - 16, width: 5, height: 5)), with: .color(Color.red.opacity(0.55 + 0.25 * sin(t * 3 + Double(i)))))
                    }
                    for wy in stride(from: by + 8, to: size.height - 8, by: 11) {
                        for wx in stride(from: x + 4, to: x + w - 4, by: 8) {
                            if (i + Int(wx) + Int(wy) + Int(t * 2.2)) % 4 != 0 {
                                let warm = ((i + Int(wx)) % 3 == 0)
                                ctx.fill(Path(CGRect(x: wx, y: wy, width: 3.5, height: 4.5)), with: .color(
                                    warm
                                        ? Color(red: 1, green: 0.88, blue: 0.55).opacity(0.88)
                                        : Color(red: 0.65, green: 0.82, blue: 0.95).opacity(0.55)
                                ))
                            }
                        }
                    }
                    // Fire-escape ladders
                    if i % 2 == 0 && w > 22 {
                        ctx.stroke(
                            Path(CGRect(x: x + w - 8, y: by + 6, width: 6, height: h - 14)),
                            with: .color(Color.white.opacity(0.20)),
                            lineWidth: 1
                        )
                        for r in stride(from: by + 12, to: size.height - 10, by: 9) {
                            ctx.fill(Path(CGRect(x: x + w - 8, y: r, width: 6, height: 1.4)), with: .color(Color.white.opacity(0.24)))
                        }
                    }
                    x += w + 2
                    i += 1
                }
                // Mullions
                for mx in [size.width * 0.33, size.width * 0.66] {
                    ctx.fill(Path(CGRect(x: mx - 2, y: 0, width: 4, height: size.height)), with: .color(.white.opacity(0.88)))
                }
                // Horizontal sash
                ctx.fill(Path(CGRect(x: 0, y: size.height * 0.48, width: size.width, height: 3)), with: .color(.white.opacity(0.75)))
            }
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white, lineWidth: 3))
            .overlay(alignment: .bottomTrailing) {
                VStack(spacing: 0) {
                    Circle()
                        .fill(Color(red: 1.0, green: 0.88, blue: 0.55).opacity(0.9))
                        .frame(width: 11, height: 11)
                        .shadow(color: Color(red: 1.0, green: 0.85, blue: 0.4).opacity(0.75), radius: 9)
                    Rectangle()
                        .fill(Color.black.opacity(0.45))
                        .frame(width: 2, height: 24)
                }
                .padding(.trailing, 28)
                .padding(.bottom, 10)
            }
            .overlay(alignment: .top) {
                // Curtain rod
                Capsule()
                    .fill(Color(red: 0.55, green: 0.48, blue: 0.38))
                    .frame(height: 4)
                    .padding(.horizontal, 6)
                    .padding(.top, 2)
            }
            .overlay(alignment: .leading) {
                LinearGradient(colors: [Color(red: 0.55, green: 0.22, blue: 0.32), Color(red: 0.72, green: 0.35, blue: 0.42)], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 20)
                    .overlay(alignment: .trailing) {
                        // Curtain fold highlight
                        Rectangle().fill(Color.white.opacity(0.12)).frame(width: 3)
                    }
            }
            .overlay(alignment: .trailing) {
                LinearGradient(colors: [Color(red: 0.72, green: 0.35, blue: 0.42), Color(red: 0.55, green: 0.22, blue: 0.32)], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 20)
            }
            .overlay {
                TimelineView(.animation(minimumInterval: 1 / 20)) { timeline in
                    let t = timeline.date.timeIntervalSinceReferenceDate
                    Canvas { ctx, size in
                        for i in 0..<22 {
                            let x = size.width * CGFloat((Double(i) * 0.065 + t * 0.045).truncatingRemainder(dividingBy: 1))
                            let y = size.height * CGFloat((Double(i) * 0.11 + t * 0.58).truncatingRemainder(dividingBy: 1))
                            var streak = Path()
                            streak.move(to: CGPoint(x: x, y: y))
                            streak.addLine(to: CGPoint(x: x + 1.8, y: y + 16))
                            ctx.stroke(streak, with: .color(.white.opacity(0.26)), lineWidth: 1)
                        }
                    }
                }
                .allowsHitTesting(false)
            }
        }
    }

    private func couchBlock(faceCamera: Bool) -> some View {
        ZStack(alignment: .bottomLeading) {
            // Seat cushion
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.46, green: 0.48, blue: 0.52), Color(red: 0.36, green: 0.38, blue: 0.42)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
                .frame(height: faceCamera ? 60 : 50)
                .padding(.leading, 20)
                .overlay(alignment: .top) {
                    // Seam
                    Capsule().fill(Color.black.opacity(0.12)).frame(height: 2).padding(.horizontal, 28).padding(.top, 18)
                }
            // Back cushion
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(red: 0.40, green: 0.42, blue: 0.46))
                .frame(width: faceCamera ? 120 : 90, height: faceCamera ? 36 : 28)
                .offset(x: faceCamera ? 36 : 30, y: faceCamera ? -58 : -48)
            // Arm
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(red: 0.34, green: 0.36, blue: 0.40))
                .frame(width: faceCamera ? 36 : 30, height: faceCamera ? 112 : 92)
                .overlay(alignment: .top) {
                    Capsule().fill(Color(red: 0.42, green: 0.44, blue: 0.48)).frame(height: 14).padding(4)
                }
            // Pink phone resting on cushion before pickup
            Capsule()
                .fill(Color(red: 0.95, green: 0.66, blue: 0.75))
                .frame(width: 36, height: 28)
                .overlay(RoundedRectangle(cornerRadius: 4).fill(Color(red: 0.08, green: 0.10, blue: 0.14)).padding(5))
                .offset(x: 42, y: faceCamera ? -54 : -44)
            // Throw pillow
            RoundedRectangle(cornerRadius: 6)
                .fill(Color(red: 0.92, green: 0.55, blue: 0.48))
                .frame(width: faceCamera ? 30 : 24, height: faceCamera ? 24 : 18)
                .rotationEffect(.degrees(-16))
                .offset(x: faceCamera ? 54 : 48, y: faceCamera ? -40 : -32)
            // Quilt on arm
            RoundedRectangle(cornerRadius: 4)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.85, green: 0.72, blue: 0.55), Color(red: 0.72, green: 0.48, blue: 0.42)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
                .frame(width: faceCamera ? 24 : 18, height: faceCamera ? 52 : 40)
                .overlay(
                    VStack(spacing: 4) {
                        ForEach(0..<4, id: \.self) { _ in
                            Capsule().fill(Color.white.opacity(0.22)).frame(height: 2)
                        }
                    }
                    .padding(4)
                )
                .offset(x: faceCamera ? 8 : 6, y: faceCamera ? -22 : -16)
            // Rider on couch
            ZStack {
                VStack(spacing: 0) {
                    Circle().fill(riderSkinColor).frame(width: faceCamera ? 40 : 28, height: faceCamera ? 40 : 28)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(riderShirtColor)
                        .frame(width: faceCamera ? 48 : 36, height: faceCamera ? 52 : 40)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(uiColor: save.look.pants.color))
                        .frame(width: faceCamera ? 44 : 32, height: faceCamera ? 18 : 12)
                        .offset(y: -4)
                }
                Capsule()
                    .fill(riderHairColor)
                    .frame(width: faceCamera ? 38 : 26, height: faceCamera ? 12 : 8)
                    .offset(y: faceCamera ? -48 : -36)
            }
            .offset(x: faceCamera ? 78 : 70, y: faceCamera ? -72 : -55)
        }
    }

    private func phoneShell(compact: Bool) -> some View {
        let w: CGFloat = compact ? 42 : 118
        let h: CGFloat = compact ? 78 : 210
        return RoundedRectangle(cornerRadius: compact ? 10 : 22, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 1.0, green: 0.72, blue: 0.82),
                        Color(red: 0.95, green: 0.55, blue: 0.70)
                    ],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
            )
            .frame(width: w, height: h)
            .overlay(alignment: .top) {
                Capsule()
                    .fill(Color.black.opacity(0.22))
                    .frame(width: compact ? 12 : 36, height: compact ? 3 : 5)
                    .padding(.top, compact ? 5 : 10)
            }
            .overlay(alignment: .bottom) {
                Capsule()
                    .fill(Color.white.opacity(0.35))
                    .frame(width: compact ? 14 : 36, height: compact ? 2 : 4)
                    .padding(.bottom, compact ? 5 : 10)
            }
            .overlay(
                RoundedRectangle(cornerRadius: compact ? 6 : 14, style: .continuous)
                    .fill(Color(red: 0.08, green: 0.10, blue: 0.14))
                    .padding(compact ? 4 : 9)
            )
            .overlay {
                // Soft face-cam glint (B95 screen faces camera)
                RoundedRectangle(cornerRadius: compact ? 6 : 14, style: .continuous)
                    .stroke(Color.white.opacity(0.18), lineWidth: 1)
                    .padding(compact ? 4 : 9)
            }
            .shadow(color: .black.opacity(0.3), radius: compact ? 4 : 12, y: 4)
    }

    /// B95 / storyboard: pastel-pink phone with screen facing the camera; age-5 farm lesson video.
    private var phoneWithMemory: some View {
        TimelineView(.animation(minimumInterval: 1 / 24)) { timeline in
            let rawT: TimeInterval = timeline.date.timeIntervalSinceReferenceDate
            let t: TimeInterval = (beat == .ninaLine) ? 2.4 : rawT
            let showNinaCue: Bool = (beat == .ninaLine)
            let hayMood: Bool = (beat == .missHay)
            phoneMemoryPhone(t: t, showNinaCue: showNinaCue, hayMood: hayMood)
        }
    }

    @ViewBuilder
    private func phoneMemoryPhone(t: TimeInterval, showNinaCue: Bool, hayMood: Bool) -> some View {
            ZStack {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 1.0, green: 0.72, blue: 0.82),
                                Color(red: 0.95, green: 0.55, blue: 0.70)
                            ],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 118, height: 210)
                    .shadow(color: .black.opacity(0.35), radius: 12, y: 6)
                    .overlay(
                        Capsule()
                            .fill(Color.black.opacity(0.18))
                            .frame(width: 36, height: 5)
                            .padding(.top, 10),
                        alignment: .top
                    )
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color(red: 0.08, green: 0.10, blue: 0.14))
                    .frame(width: 100, height: 178)
                    .overlay {
                        ZStack(alignment: .topLeading) {
                            Canvas { ctx, size in
                                // Right-side-up age-5 lesson at Nina's farm (B25/B88).
                                let skyGrad = Gradient(colors: [
                                    Color(red: 0.48, green: 0.74, blue: 0.94),
                                    Color(red: 0.72, green: 0.86, blue: 0.95)
                                ])
                                ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .linearGradient(skyGrad, startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height * 0.55)))
                                // Soft sun
                                ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.72, y: size.height * 0.06, width: 22, height: 22)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.55).opacity(0.9)))
                                ctx.fill(Path(CGRect(x: 0, y: size.height * 0.48, width: size.width, height: size.height * 0.52)), with: .color(Color(red: 0.38, green: 0.64, blue: 0.32)))
                                // Dirt ring
                                ctx.stroke(Path(ellipseIn: CGRect(x: size.width * 0.12, y: size.height * 0.58, width: size.width * 0.76, height: size.height * 0.28)), with: .color(Color(red: 0.62, green: 0.52, blue: 0.38).opacity(0.55)), lineWidth: 10)
                                // Red barn + loft
                                let barnX = size.width * 0.06
                                let barnY = size.height * 0.28
                                let barnW = size.width * 0.48
                                let barnH = size.height * 0.30
                                ctx.fill(Path(CGRect(x: barnX, y: barnY, width: barnW, height: barnH)), with: .color(Color(red: 0.72, green: 0.26, blue: 0.22)))
                                for s in 0..<3 {
                                    ctx.fill(Path(CGRect(x: barnX + barnW * (0.2 + CGFloat(s) * 0.2), y: barnY + 4, width: 1.2, height: barnH - 8)), with: .color(Color.black.opacity(0.12)))
                                }
                                var roof = Path()
                                roof.move(to: CGPoint(x: barnX - 5, y: barnY))
                                roof.addLine(to: CGPoint(x: barnX + barnW / 2, y: barnY - size.height * 0.11))
                                roof.addLine(to: CGPoint(x: barnX + barnW + 5, y: barnY))
                                roof.closeSubpath()
                                ctx.fill(roof, with: .color(Color(red: 0.32, green: 0.36, blue: 0.42)))
                                ctx.fill(Path(roundedRect: CGRect(x: barnX + barnW * 0.38, y: barnY + barnH * 0.4, width: barnW * 0.24, height: barnH * 0.52), cornerRadius: 2), with: .color(Color(red: 0.22, green: 0.16, blue: 0.12)))
                                ctx.fill(Path(CGRect(x: barnX + barnW * 0.42, y: barnY + barnH * 0.12, width: barnW * 0.16, height: barnH * 0.14)), with: .color(Color.black.opacity(0.4)))
                                // White paddock fence
                                for i in 0..<6 {
                                    let fx = size.width * 0.05 + CGFloat(i) * size.width * 0.15
                                    ctx.fill(Path(CGRect(x: fx, y: size.height * 0.60, width: 3, height: size.height * 0.14)), with: .color(.white.opacity(0.92)))
                                }
                                ctx.fill(Path(CGRect(x: size.width * 0.04, y: size.height * 0.64, width: size.width * 0.92, height: 2.5)), with: .color(.white.opacity(0.88)))
                                ctx.fill(Path(CGRect(x: size.width * 0.04, y: size.height * 0.70, width: size.width * 0.92, height: 2)), with: .color(.white.opacity(0.7)))
                                // Lesson horse walking
                                let hx = size.width * (0.46 + 0.16 * sin(t * 0.85))
                                let hy = size.height * 0.56
                                for i in 0..<4 {
                                    let lx = hx + 3 + CGFloat(i) * 5.5
                                    let bob = sin(t * 4.2 + Double(i)) * 2.2
                                    ctx.fill(Path(CGRect(x: lx, y: hy + 12 + bob, width: 2.6, height: 11)), with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))
                                }
                                ctx.fill(Path(ellipseIn: CGRect(x: hx, y: hy, width: 28, height: 15)), with: .color(Color(red: 0.48, green: 0.30, blue: 0.16)))
                                ctx.fill(Path(ellipseIn: CGRect(x: hx + 20, y: hy - 2, width: 14, height: 11)), with: .color(Color(red: 0.42, green: 0.26, blue: 0.14)))
                                ctx.fill(Path(ellipseIn: CGRect(x: hx + 28, y: hy, width: 10, height: 7)), with: .color(Color(red: 0.42, green: 0.26, blue: 0.14)))
                                // Child rider + pink helmet
                                ctx.fill(Path(ellipseIn: CGRect(x: hx + 7, y: hy - 15, width: 13, height: 13)), with: .color(Color(uiColor: Theme.skinLight)))
                                ctx.fill(Path(ellipseIn: CGRect(x: hx + 6, y: hy - 19, width: 15, height: 9)), with: .color(Color(red: 0.95, green: 0.66, blue: 0.75)))
                                ctx.fill(Path(roundedRect: CGRect(x: hx + 6, y: hy - 4, width: 14, height: 10), cornerRadius: 2), with: .color(Color(red: 0.35, green: 0.55, blue: 0.85)))
                                // Nina walking behind
                                let nx = size.width * (0.16 + 0.06 * sin(t * 0.65))
                                ctx.fill(Path(ellipseIn: CGRect(x: nx, y: size.height * 0.44, width: 12, height: 12)), with: .color(Color(uiColor: Theme.skinLight)))
                                ctx.fill(Path(ellipseIn: CGRect(x: nx - 1, y: size.height * 0.42, width: 14, height: 7)), with: .color(Color(red: 0.85, green: 0.82, blue: 0.78)))
                                ctx.fill(Path(roundedRect: CGRect(x: nx - 2, y: size.height * 0.50, width: 16, height: 22), cornerRadius: 3), with: .color(Color(red: 0.78, green: 0.60, blue: 0.66)))
                                // Soft flowers
                                for i in 0..<5 {
                                    let fx = size.width * (0.1 + CGFloat(i) * 0.16)
                                    ctx.fill(Path(ellipseIn: CGRect(x: fx, y: size.height * 0.78, width: 5, height: 5)), with: .color(Color(red: 1.0, green: 0.55, blue: 0.70).opacity(0.85)))
                                }
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                            // Age-5 clarity badge + play/pause
                            HStack(spacing: 4) {
                                Text(showNinaCue ? "❚❚" : (hayMood ? "♡" : (beat == .memoryVideo ? "● REC" : "▶")))
                                    .font(.system(size: 7, weight: .bold, design: .rounded))
                                    .foregroundStyle(showNinaCue ? Color.yellow : .white)
                                Text("AGE 5 · NINA'S FARM")
                                    .font(.custom("AvenirNext-Bold", size: 9))
                                    .foregroundStyle(.white)
                            }
                            .padding(.horizontal, 5)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.55))
                            .clipShape(Capsule())
                            .padding(10)

                            if showNinaCue {
                                Text("“Heels down!”")
                                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 4)
                                    .background(Color(red: 0.72, green: 0.28, blue: 0.24).opacity(0.9))
                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                                    .padding(10)
                            }

                            if hayMood {
                                Color(red: 0.85, green: 0.72, blue: 0.35).opacity(0.18)
                                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                    .padding(6)
                                Text("smell of hay…")
                                    .font(.system(size: 8, weight: .medium, design: .rounded))
                                    .foregroundStyle(.white.opacity(0.85))
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                                    .padding(12)
                            }

                            // Soft timeline scrubber (phone chrome)
                            VStack {
                                Spacer()
                                HStack(spacing: 4) {
                                    Capsule()
                                        .fill(Color.white.opacity(0.85))
                                        .frame(width: showNinaCue ? 48 : (hayMood ? 72 : 28), height: 3)
                                    Capsule()
                                        .fill(Color.white.opacity(0.25))
                                        .frame(height: 3)
                                }
                                .padding(.horizontal, 8)
                                .padding(.bottom, 8)
                            }
                        }
                        .padding(6)
                    }
            }
            .opacity(hayMood ? 0.88 : 1)
            // Slight tilt only — screen still faces the camera (B95).
            .rotation3DEffect(.degrees(beat == .nycIntro ? 10 : (hayMood ? 8 : 4)), axis: (x: 0.12, y: 1, z: 0), perspective: 0.55)
            .rotationEffect(.degrees(beat == .nycIntro ? -8 : (hayMood ? -6 : -3)))
    }


    private var callOverlay: some View {
        let answered: Bool = callAnswered
        let pulse: Bool = ringPulse
        return callOverlayBody(callAnswered: answered, ringPulse: pulse)
    }

    @ViewBuilder
    private func callOverlayBody(callAnswered: Bool, ringPulse: Bool) -> some View {
        ZStack {
            Color.black.opacity(callAnswered ? 0.38 : 0.32).ignoresSafeArea()
                .allowsHitTesting(false)
            VStack {
                Spacer()
                VStack(spacing: 16) {
                    // Mom avatar + ring ripples
                    ZStack {
                        if !callAnswered {
                            ForEach(0..<3, id: \.self) { i in
                                Circle()
                                    .stroke(Color(red: 0.95, green: 0.72, blue: 0.78).opacity(ringPulse ? 0.35 - Double(i) * 0.1 : 0.12), lineWidth: 3)
                                    .frame(width: CGFloat(92 + i * 26), height: CGFloat(92 + i * 26))
                                    .scaleEffect(ringPulse ? 1.10 : 0.94)
                            }
                        }
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color(red: 0.95, green: 0.72, blue: 0.78), Color(red: 0.85, green: 0.45, blue: 0.55)],
                                    startPoint: .top, endPoint: .bottom
                                )
                            )
                            .frame(width: 82, height: 82)
                            .overlay(Circle().stroke(Color.white.opacity(0.35), lineWidth: 2))
                            .scaleEffect(ringPulse && !callAnswered ? 1.08 : 1.0)
                            .animation(.easeInOut(duration: 0.60).repeatForever(autoreverses: true), value: ringPulse)
                        VStack(spacing: 0) {
                            Circle().fill(Color(uiColor: Theme.skinMedium)).frame(width: 30, height: 30)
                            Capsule().fill(Color(uiColor: Theme.hairBrown)).frame(width: 34, height: 9).offset(y: -26)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color(red: 0.45, green: 0.55, blue: 0.72))
                                .frame(width: 38, height: 24)
                                .offset(y: -6)
                        }
                    }
                    Text("Mom ❤ · home")
                        .font(.custom("AvenirNext-Bold", size: 28))
                        .foregroundStyle(.white)
                    HStack(spacing: 6) {
                        Text("mobile · home · NYC")
                            .font(.custom("AvenirNext-Medium", size: 23))
                            .foregroundStyle(.white.opacity(0.45))
                        // Soft cellular bars
                        HStack(alignment: .bottom, spacing: 1.5) {
                            ForEach(0..<4, id: \.self) { i in
                                RoundedRectangle(cornerRadius: 0.5)
                                    .fill(Color.white.opacity(i < 3 ? 0.65 : 0.28))
                                    .frame(width: 2.5, height: CGFloat(5 + i * 2))
                            }
                        }
                        .padding(.bottom, 1)
                    }
                    Text(callAnswered ? "connected · FaceTime audio · Mom" : "incoming call… · ring")
                        .font(.custom("AvenirNext-Medium", size: 37))
                        .foregroundStyle(callAnswered ? Color(red: 0.45, green: 0.90, blue: 0.55) : .white.opacity(0.75))
                    if callAnswered {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.title)
                                .foregroundStyle(Color(red: 0.45, green: 0.90, blue: 0.55))
                            Text("picking up… · Mom")
                                .font(.custom("AvenirNext-DemiBold", size: 50))
                                .foregroundStyle(Color(red: 0.45, green: 0.90, blue: 0.55))
                        }
                        .padding(.top, 4)
                        HStack(spacing: 32) {
                            Image(systemName: "mic.fill")
                            Image(systemName: "speaker.wave.2.fill")
                            Image(systemName: "phone.down.fill")
                        }
                        .font(.title3)
                        .foregroundStyle(.white.opacity(0.55))
                        .padding(.top, 10)
                    } else {
                        // Ringing bars
                        HStack(spacing: 7) {
                            ForEach(0..<5, id: \.self) { i in
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color.green.opacity(0.7))
                                    .frame(width: 6, height: ringPulse ? CGFloat(10 + i * 4) : CGFloat(8 + (4 - i) * 3))
                                    .animation(.easeInOut(duration: 0.40).repeatForever(autoreverses: true).delay(Double(i) * 0.05), value: ringPulse)
                            }
                        }
                        Text("ringtone · Mom ❤ · soft")
                            .font(.custom("AvenirNext-Medium", size: 39))
                            .foregroundStyle(.white.opacity(0.45))
                        HStack(spacing: 44) {
                            Button(action: answerCall) {
                                VStack(spacing: 8) {
                                    ZStack {
                                        Circle()
                                            .stroke(Color(red: 0.22, green: 0.72, blue: 0.42).opacity(ringPulse ? 0.45 : 0.2), lineWidth: 3)
                                            .frame(width: 88, height: 88)
                                            .scaleEffect(ringPulse ? 1.12 : 1.0)
                                        Circle()
                                            .fill(Color(red: 0.22, green: 0.72, blue: 0.42))
                                            .frame(width: 78, height: 78)
                                            .scaleEffect(ringPulse ? 1.08 : 1.0)
                                            .overlay(
                                                Image(systemName: "phone.fill")
                                                    .font(.title)
                                                    .foregroundStyle(.white)
                                                    .rotationEffect(.degrees(ringPulse ? 12 : -8))
                                            )
                                            .shadow(color: Color(red: 0.22, green: 0.72, blue: 0.42).opacity(0.55), radius: 10)
                                    }
                                    .animation(.easeInOut(duration: 0.55).repeatForever(autoreverses: true), value: ringPulse)
                                    Text("Answer · pick up")
                                        .font(.custom("AvenirNext-DemiBold", size: 20))
                                        .foregroundStyle(.white)
                                    Text("slide to pick up · Mom")
                                        .font(.custom("AvenirNext-Medium", size: 40))
                                        .foregroundStyle(.white.opacity(0.50))
                                }
                                .frame(minWidth: 100, minHeight: 120)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Answer Mom's call")

                            // Decline is secondary — browser only offers Answer; keep for realism.
                            Button(action: answerCall) {
                                VStack(spacing: 8) {
                                    Circle()
                                        .fill(Color(red: 0.82, green: 0.28, blue: 0.28).opacity(0.85))
                                        .frame(width: 62, height: 62)
                                        .overlay(
                                            Image(systemName: "phone.down.fill")
                                                .font(.title3)
                                                .foregroundStyle(.white)
                                        )
                                    Text("Decline · later · soft")
                                        .font(.custom("AvenirNext-DemiBold", size: 18))
                                        .foregroundStyle(.white.opacity(0.72))
                                }
                                .frame(minWidth: 80, minHeight: 96)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Decline call")
                        }
                        .padding(.top, 6)
                    }
                }
                .padding(28)
                .frame(maxWidth: 360)
                .background(
                    LinearGradient(
                        colors: [Color.black.opacity(0.72), Color(red: 0.12, green: 0.10, blue: 0.18).opacity(0.78)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .shadow(color: .black.opacity(0.35), radius: 18, y: 8)
                .padding(.bottom, 56)
            }
        }
    }

    private var photoScene: some View {
        let focusNow = (beat == .photoMess)
        let focusThen = (beat == .photoBringBack || beat == .photoShow)
        let focusBoth = (beat == .photoComing || beat == .photoShow)
        return VStack(spacing: 18) {
            HStack(spacing: 10) {
                Image(systemName: "photo.on.rectangle.angled")
                    .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))
                    .symbolEffect(.bounce, value: beat == .photoShow)
                Text("Mom sent 2 photos · keep")
                    .font(.custom("AvenirNext-Bold", size: 55))
                    .foregroundStyle(.white)
                Text("camera roll · then & now · Mom")
                    .font(.custom("AvenirNext-Medium", size: 48))
                    .tracking(2.0)
                    .foregroundStyle(.white.opacity(0.5))
                if beat == .photoShow {
                    Text("✧")
                        .font(.title3)
                        .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))
                        .transition(.scale.combined(with: .opacity))
                    Text("··· ✦ ···")
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                        .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55).opacity(0.7))
                        .transition(.opacity)
                }
            }
            .padding(.top, 56)
            HStack(spacing: 12) {
                farmPhotoCard(weathered: false, caption: "Then — the summer you were five")
                    .rotationEffect(.degrees(-2))
                    .scaleEffect(focusThen || focusBoth ? 1.04 : (focusNow ? 0.92 : 1.0))
                    .opacity(focusNow ? 0.55 : 1.0)
                    .shadow(color: focusThen ? Color(red: 0.95, green: 0.82, blue: 0.55).opacity(0.55) : .clear, radius: 10)
                    .overlay(alignment: .topLeading) {
                        if focusThen {
                            Text("bring it back")
                                .font(.system(size: 8, weight: .bold, design: .rounded))
                                .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.18))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(Color(red: 0.95, green: 0.88, blue: 0.55))
                                .clipShape(Capsule())
                                .offset(x: 6, y: 8)
                        }
                    }
                farmPhotoCard(weathered: true, caption: "Now — \(save.farmName) today")
                    .rotationEffect(.degrees(2))
                    .scaleEffect(focusNow || focusBoth ? 1.04 : (focusThen && !focusBoth ? 0.92 : 1.0))
                    .opacity(focusThen && !focusBoth && !focusNow ? 0.55 : 1.0)
                    .shadow(color: focusNow ? Color.orange.opacity(0.45) : .clear, radius: 10)
                    .overlay(alignment: .topTrailing) {
                        if focusNow {
                            Text("lost its red")
                                .font(.system(size: 8, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(Color(red: 0.72, green: 0.28, blue: 0.24))
                                .clipShape(Capsule())
                                .offset(x: -6, y: 8)
                        }
                    }
            }
            .animation(.easeInOut(duration: 0.35), value: beat)
            .padding(.horizontal, 14)
            .transition(.scale.combined(with: .opacity))

            // Packing for the move (photoComing → drive).
            if beat == .photoComing {
                VStack(spacing: 13) {
                    HStack(spacing: 8) {
                        Image(systemName: "shippingbox.fill")
                            .font(.system(size: 33, weight: .semibold))
                            .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))
                        Text("Moving day · packed")
                            .font(.custom("AvenirNext-Bold", size: 26))
                            .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.65))
                        Text("· packed for \(save.farmName) · go")
                            .font(.custom("AvenirNext-Medium", size: 24))
                            .foregroundStyle(.white.opacity(0.66))
                        Text("city → ranch · two weeks · packed")
                            .font(.custom("AvenirNext-Medium", size: 23))
                            .tracking(1.2)
                            .foregroundStyle(.white.opacity(0.50))
                    }
                    HStack(spacing: 16) {
                        // Soft suitcase with strap
                        ZStack(alignment: .top) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(red: 0.40, green: 0.46, blue: 0.58), Color(red: 0.28, green: 0.34, blue: 0.46)],
                                        startPoint: .top, endPoint: .bottom
                                    )
                                )
                                .frame(width: 46, height: 52)
                            Capsule().fill(Color(red: 0.55, green: 0.60, blue: 0.70)).frame(width: 19, height: 8).offset(y: -3)
                            Capsule().fill(Color(red: 0.75, green: 0.72, blue: 0.55)).frame(width: 22, height: 3).offset(y: 16)
                        }
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.22), lineWidth: 1))
                        ForEach(0..<3, id: \.self) { i in
                            VStack(spacing: 5) {
                                ZStack(alignment: .topTrailing) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(
                                            LinearGradient(
                                                colors: [Color(red: 0.80, green: 0.62, blue: 0.38), Color(red: 0.62, green: 0.46, blue: 0.28)],
                                                startPoint: .top, endPoint: .bottom
                                            )
                                        )
                                        .frame(width: 56, height: 48)
                                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.black.opacity(0.22), lineWidth: 1))
                                        .overlay(alignment: .top) {
                                            Rectangle().fill(Color.black.opacity(0.12)).frame(height: 2).padding(.top, 8)
                                        }
                                        .overlay {
                                            // Soft packing tape X
                                            Path { path in
                                                path.move(to: CGPoint(x: 8, y: 8))
                                                path.addLine(to: CGPoint(x: 34, y: 26))
                                                path.move(to: CGPoint(x: 34, y: 8))
                                                path.addLine(to: CGPoint(x: 8, y: 26))
                                            }
                                            .stroke(Color(red: 0.85, green: 0.75, blue: 0.35).opacity(0.70), lineWidth: 1.5)
                                        }
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 18))
                                        .foregroundStyle(Color(red: 0.28, green: 0.72, blue: 0.42))
                                        .offset(x: 5, y: -5)
                                }
                                Text(["clothes", "photos", "tack"][i])
                                    .font(.custom("AvenirNext-Medium", size: 10))
                                    .foregroundStyle(.white.opacity(0.82))
                                Text(["NYC→", "Nina", "barn"][i])
                                    .font(.custom("AvenirNext-Bold", size: 9))
                                    .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55).opacity(0.75))
                            }
                        }
                    }
                    // Soft car silhouette cue → drive beat
                    HStack(spacing: 5) {
                        Image(systemName: "car.fill")
                            .font(.system(size: 17))
                            .foregroundStyle(Color(red: 0.86, green: 0.38, blue: 0.46))
                        Text("hatchback waiting downstairs")
                            .font(.custom("AvenirNext-Medium", size: 11))
                            .foregroundStyle(.white.opacity(0.58))
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.34))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .padding(.top, 8)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }

            if beat == .photoBringBack {
                Text("Nina: “you'd be the one to bring it back.”")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.18))
                    .padding(10)
                    .background(Color(red: 1.0, green: 0.94, blue: 0.72))
                    .rotationEffect(.degrees(-2))
                    .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
                    .padding(.top, 6)
                    .transition(.scale.combined(with: .opacity))
            }
            Spacer()
        }
    }

    private func farmPhotoCard(weathered: Bool, caption: String) -> some View {
        VStack(spacing: 8) {
            Canvas { ctx, size in
                let sky = weathered
                    ? Color(red: 0.68, green: 0.74, blue: 0.78)
                    : Color(red: 0.52, green: 0.76, blue: 0.94)
                let grass = weathered
                    ? Color(red: 0.48, green: 0.54, blue: 0.30) // dry dull turf — no pond-green
                    : Color(red: 0.34, green: 0.60, blue: 0.28) // map-bar emerald
                let barn = weathered
                    ? Color(red: 0.56, green: 0.44, blue: 0.36) // faded timber wash
                    : Color(red: 0.70, green: 0.20, blue: 0.20) // vivid then-red
                // Soft sky gradient
                ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(sky))
                if !weathered {
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.62, y: size.height * 0.08, width: 28, height: 28)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.55).opacity(0.85)))
                    for i in 0..<3 {
                        let cx = size.width * (0.15 + CGFloat(i) * 0.22)
                        ctx.fill(Path(ellipseIn: CGRect(x: cx, y: size.height * 0.12, width: 36, height: 12)), with: .color(Color.white.opacity(0.45)))
                    }
                } else {
                    // Overcast wash
                    ctx.fill(Path(CGRect(x: 0, y: 0, width: size.width, height: size.height * 0.4)), with: .color(Color.white.opacity(0.08)))
                    // Soft grey cloud puffs
                    for i in 0..<3 {
                        let cx = size.width * (0.18 + CGFloat(i) * 0.26)
                        ctx.fill(Path(ellipseIn: CGRect(x: cx, y: size.height * 0.08, width: 42, height: 14)), with: .color(Color.white.opacity(0.22)))
                    }
                }
                ctx.fill(Path(CGRect(x: 0, y: size.height * 0.52, width: size.width, height: size.height * 0.48)), with: .color(grass))
                // Dirt drive path
                var path = Path()
                path.move(to: CGPoint(x: size.width * 0.35, y: size.height))
                path.addLine(to: CGPoint(x: size.width * 0.48, y: size.height * 0.58))
                path.addLine(to: CGPoint(x: size.width * 0.58, y: size.height * 0.58))
                path.addLine(to: CGPoint(x: size.width * 0.72, y: size.height))
                path.closeSubpath()
                ctx.fill(path, with: .color(Color(red: 0.62, green: 0.52, blue: 0.38).opacity(weathered ? 0.55 : 0.4)))

                let bx = size.width * 0.20
                let by = size.height * 0.30
                let bw = size.width * 0.50
                let bh = size.height * 0.40
                ctx.fill(Path(CGRect(x: bx, y: by, width: bw, height: bh)), with: .color(barn))
                // Board seams
                for s in 0..<4 {
                    let sx = bx + bw * (0.18 + CGFloat(s) * 0.18)
                    ctx.fill(Path(CGRect(x: sx, y: by + 3, width: 1.2, height: bh - 6)), with: .color(Color.black.opacity(weathered ? 0.18 : 0.10)))
                }
                var roof = Path()
                roof.move(to: CGPoint(x: bx - 7, y: by))
                roof.addLine(to: CGPoint(x: bx + bw / 2, y: by - size.height * 0.15))
                roof.addLine(to: CGPoint(x: bx + bw + 7, y: by))
                roof.closeSubpath()
                ctx.fill(roof, with: .color(weathered ? Color(red: 0.34, green: 0.33, blue: 0.31) : Color(red: 0.32, green: 0.36, blue: 0.42)))
                // Door + loft
                ctx.fill(Path(roundedRect: CGRect(x: bx + bw * 0.36, y: by + bh * 0.38, width: bw * 0.28, height: bh * 0.55), cornerRadius: 2), with: .color(Color(red: 0.22, green: 0.18, blue: 0.14).opacity(0.85)))
                ctx.fill(Path(CGRect(x: bx + bw * 0.40, y: by + bh * 0.12, width: bw * 0.18, height: bh * 0.16)), with: .color(Color.black.opacity(0.45)))

                // Fence posts + rail
                for i in 0..<7 {
                    let fx = size.width * 0.06 + CGFloat(i) * size.width * 0.13
                    let lean: CGFloat = weathered && i % 3 == 1 ? 3 : 0
                    ctx.fill(Path(CGRect(x: fx + lean, y: size.height * 0.66, width: 3.5, height: size.height * 0.14)), with: .color(weathered ? Color(red: 0.55, green: 0.50, blue: 0.42) : Color.white.opacity(0.92)))
                }
                ctx.fill(Path(CGRect(x: size.width * 0.06, y: size.height * 0.70, width: size.width * 0.82, height: 2.5)), with: .color(weathered ? Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.8) : Color.white.opacity(0.75)))

                if weathered {
                    // Weeds + mess yard
                    for i in 0..<10 {
                        let wx = size.width * (0.08 + CGFloat(i) * 0.085)
                        ctx.fill(Path(ellipseIn: CGRect(x: wx, y: size.height * 0.74, width: 7, height: 16)), with: .color(Color(red: 0.40, green: 0.46, blue: 0.22)))
                    }
                    // Discarded tire
                    ctx.stroke(Path(ellipseIn: CGRect(x: size.width * 0.70, y: size.height * 0.78, width: 24, height: 15)), with: .color(.black.opacity(0.72)), lineWidth: 4)
                    // Rusted trough
                    ctx.fill(Path(roundedRect: CGRect(x: size.width * 0.08, y: size.height * 0.80, width: 28, height: 10), cornerRadius: 2), with: .color(Color(red: 0.48, green: 0.42, blue: 0.36)))
                    // Peeling paint flecks on barn
                    for i in 0..<6 {
                        let px = bx + bw * (0.1 + CGFloat(i) * 0.12)
                        let py = by + bh * (0.2 + CGFloat(i % 3) * 0.15)
                        ctx.fill(Path(ellipseIn: CGRect(x: px, y: py, width: 5, height: 3)), with: .color(Color(red: 0.72, green: 0.62, blue: 0.52).opacity(0.55)))
                    }
                } else {
                    // Flower dots along fence
                    for i in 0..<8 {
                        let fx = size.width * (0.10 + CGFloat(i) * 0.09)
                        ctx.fill(Path(ellipseIn: CGRect(x: fx, y: size.height * 0.78, width: 7, height: 7)), with: .color(Color(red: 1.0, green: 0.55, blue: 0.70)))
                    }
                    // Age-5 lesson: Morgan + pink helmet rider (B25 Then photo)
                    let hx = size.width * 0.60
                    let hy = size.height * 0.56
                    // Legs
                    ctx.fill(Path(CGRect(x: hx + 4, y: hy + 10, width: 4, height: 12)), with: .color(Color(red: 0.40, green: 0.24, blue: 0.14)))
                    ctx.fill(Path(CGRect(x: hx + 18, y: hy + 10, width: 4, height: 12)), with: .color(Color(red: 0.40, green: 0.24, blue: 0.14)))
                    // Body + neck + head
                    ctx.fill(Path(ellipseIn: CGRect(x: hx, y: hy, width: 30, height: 16)), with: .color(Color(red: 0.48, green: 0.30, blue: 0.16)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + 22, y: hy - 6, width: 14, height: 10)), with: .color(Color(red: 0.48, green: 0.30, blue: 0.16)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + 30, y: hy - 4, width: 10, height: 7)), with: .color(Color(red: 0.48, green: 0.30, blue: 0.16)))
                    // Rider
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + 8, y: hy - 16, width: 12, height: 12)), with: .color(riderSkinColor))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + 7, y: hy - 20, width: 14, height: 9)), with: .color(Color(red: 0.95, green: 0.66, blue: 0.75)))
                    ctx.fill(Path(CGRect(x: hx + 10, y: hy - 6, width: 8, height: 10)), with: .color(Color(red: 0.85, green: 0.55, blue: 0.65)))
                }
            }
            .aspectRatio(4 / 3, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.92), lineWidth: 3))

            Text(caption)
                .font(.custom("AvenirNext-Medium", size: 11))
                .foregroundStyle(Color(red: 0.25, green: 0.22, blue: 0.20).opacity(0.9))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Text(weathered ? "Mom · last week" : "Nina · age 5 summer")
                .font(.custom("AvenirNext-Medium", size: 13))
                .foregroundStyle(Color(red: 0.45, green: 0.40, blue: 0.35).opacity(0.75))
                .italic()
        }
        .padding(10)
        .padding(.top, 6)
        .background(Color(red: 0.96, green: 0.94, blue: 0.90))
        .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
        .overlay(alignment: .topLeading) {
            // Polaroid tape
            RoundedRectangle(cornerRadius: 1)
                .fill(Color.white.opacity(0.75))
                .frame(width: 28, height: 10)
                .rotationEffect(.degrees(-8))
                .offset(x: 12, y: -3)
        }
        .overlay(alignment: .topTrailing) {
            Text(weathered ? "NOW" : "THEN")
                .font(.custom("AvenirNext-Bold", size: 14))
                .foregroundStyle(weathered ? Color(red: 0.72, green: 0.28, blue: 0.24) : Color(red: 0.22, green: 0.48, blue: 0.38))
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(Color.white.opacity(0.85))
                .clipShape(Capsule())
                .offset(x: -8, y: 6)
        }
        .shadow(color: .black.opacity(0.25), radius: 6, y: 3)
    }

    private var driveScene: some View {
        TimelineView(.animation(minimumInterval: 1 / 30)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            let leavingCity = (beat == .driveCity)
            let nearFarm = (beat == .driveHello || beat == .driveArrive)
            let autumn = (beat == .driveHills)
            let wheelSpin = Angle.degrees(t * 420)
            GeometryReader { geo in
                ZStack(alignment: .bottom) {
                    Canvas { ctx, size in
                        // B54: denser city skyline with lit windows (driveCity).
                        if leavingCity {
                            var x: CGFloat = 0
                            var i = 0
                            while x < size.width {
                                let w = 16 + CGFloat((i * 23) % 42)
                                let h = size.height * (0.20 + CGFloat((i * 13) % 48) / 110)
                                let by = size.height * 0.30 - h * 0.12
                                ctx.fill(Path(CGRect(x: x, y: by, width: w, height: h)), with: .color(Color(red: 0.18, green: 0.20, blue: 0.34).opacity(0.88)))
                                // Lit windows
                                var wy = by + 8
                                while wy < by + h - 10 {
                                    var wx = x + 4
                                    while wx < x + w - 6 {
                                        let lit = ((i * 7 + Int(wx) + Int(wy)) % 5) != 0
                                        if lit {
                                            ctx.fill(Path(CGRect(x: wx, y: wy, width: 3.5, height: 4.5)), with: .color(Color(red: 0.95, green: 0.88, blue: 0.55).opacity(0.55)))
                                        }
                                        wx += 7
                                    }
                                    wy += 10
                                }
                                x += w + 4
                                i += 1
                            }
                            // Soft haze above the skyline.
                            ctx.fill(Path(ellipseIn: CGRect(x: 0, y: size.height * 0.18, width: size.width, height: 36)), with: .color(Color.white.opacity(0.08)))
                            // Soft power lines dipping across the skyline
                            var wire = Path()
                            wire.move(to: CGPoint(x: 0, y: size.height * 0.26))
                            wire.addQuadCurve(to: CGPoint(x: size.width, y: size.height * 0.24), control: CGPoint(x: size.width * 0.5, y: size.height * 0.30))
                            ctx.stroke(wire, with: .color(Color.black.opacity(0.25)), lineWidth: 1)
                            var wire2 = Path()
                            wire2.move(to: CGPoint(x: 0, y: size.height * 0.28))
                            wire2.addQuadCurve(to: CGPoint(x: size.width, y: size.height * 0.27), control: CGPoint(x: size.width * 0.5, y: size.height * 0.33))
                            ctx.stroke(wire2, with: .color(Color.black.opacity(0.18)), lineWidth: 1)
                        }

                        // Far hills (dry matte meadow / autumn — map bar, no pond-green).
                        var far = Path()
                        far.move(to: CGPoint(x: 0, y: size.height))
                        for i in 0...24 {
                            let x = size.width * CGFloat(i) / 24
                            let y = size.height * (0.40 + 0.09 * sin(CGFloat(t * 0.28) + CGFloat(i) * 0.48))
                            far.addLine(to: CGPoint(x: x, y: y))
                        }
                        far.addLine(to: CGPoint(x: size.width, y: size.height))
                        far.closeSubpath()
                        ctx.fill(far, with: .color(
                            autumn
                                ? Color(red: 0.58, green: 0.46, blue: 0.26).opacity(0.88)
                                : Color(red: 0.42, green: 0.58, blue: 0.32).opacity(leavingCity ? 0.38 : 0.78)
                        ))

                        // Near hills / meadow verge.
                        var near = Path()
                        near.move(to: CGPoint(x: 0, y: size.height))
                        for i in 0...24 {
                            let x = size.width * CGFloat(i) / 24
                            let y = size.height * (0.54 + 0.07 * sin(CGFloat(t * 0.52) + CGFloat(i) * 0.65))
                            near.addLine(to: CGPoint(x: x, y: y))
                        }
                        near.addLine(to: CGPoint(x: size.width, y: size.height))
                        near.closeSubpath()
                        ctx.fill(near, with: .color(
                            autumn
                                ? Color(red: 0.60, green: 0.52, blue: 0.26).opacity(0.92)
                                : Color(red: 0.36, green: 0.55, blue: 0.28)
                        ))

                        // Soft drifting clouds.
                        if autumn || nearFarm || leavingCity {
                            for i in 0..<5 {
                                let cx = size.width * ((0.08 + CGFloat(i) * 0.2 + CGFloat(t * 0.018)).truncatingRemainder(dividingBy: 1.15))
                                let cy = size.height * (0.10 + CGFloat(i % 3) * 0.045)
                                ctx.fill(Path(ellipseIn: CGRect(x: cx, y: cy, width: 56, height: 18)), with: .color(Color.white.opacity(0.32)))
                                ctx.fill(Path(ellipseIn: CGRect(x: cx + 18, y: cy - 5, width: 32, height: 15)), with: .color(Color.white.opacity(0.24)))
                            }
                        }

                        // Coast cue when nearing farm (map bar).
                        if nearFarm {
                            ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.01, y: size.height * 0.35, width: size.width * 0.22, height: 20)), with: .color(Color(red: 0.35, green: 0.72, blue: 0.78).opacity(0.26)))
                            ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.03, y: size.height * 0.39, width: size.width * 0.15, height: 11)), with: .color(Color(red: 0.86, green: 0.74, blue: 0.48).opacity(0.32)))
                        }

                        // Autumn crowns + falling leaves.
                        if autumn {
                            for i in 0..<9 {
                                let tx = size.width * (0.05 + CGFloat(i) * 0.11)
                                let ty = size.height * (0.46 + 0.045 * sin(CGFloat(i) + t))
                                let leaf = [Color(red: 0.85, green: 0.35, blue: 0.18),
                                            Color(red: 0.90, green: 0.62, blue: 0.18),
                                            Color(red: 0.55, green: 0.48, blue: 0.22)][i % 3]
                                ctx.fill(Path(ellipseIn: CGRect(x: tx, y: ty, width: 30, height: 24)), with: .color(leaf.opacity(0.88)))
                                ctx.fill(Path(CGRect(x: tx + 13, y: ty + 20, width: 4, height: 18)), with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))
                            }
                            for i in 0..<14 {
                                let drift = (t * 0.38 + Double(i) * 0.71).truncatingRemainder(dividingBy: 1)
                                let lx = size.width * ((CGFloat(i) * 0.08 + CGFloat(sin(t + Double(i))) * 0.025).truncatingRemainder(dividingBy: 1))
                                let ly = size.height * (0.22 + CGFloat(drift) * 0.58)
                                let flake = (i % 2 == 0)
                                    ? Color(red: 0.90, green: 0.40, blue: 0.18)
                                    : Color(red: 0.92, green: 0.70, blue: 0.22)
                                ctx.fill(Path(ellipseIn: CGRect(x: lx, y: ly, width: 6, height: 4)), with: .color(flake.opacity(0.82)))
                            }
                            // Soft flock of birds crossing autumn sky
                            for i in 0..<5 {
                                let bx = size.width * ((0.15 + CGFloat(i) * 0.12 + CGFloat(t * 0.03)).truncatingRemainder(dividingBy: 1.1))
                                let by = size.height * (0.16 + CGFloat(i % 3) * 0.02)
                                var wing = Path()
                                wing.move(to: CGPoint(x: bx - 4, y: by))
                                wing.addLine(to: CGPoint(x: bx, y: by + 2))
                                wing.addLine(to: CGPoint(x: bx + 4, y: by))
                                ctx.stroke(wing, with: .color(Color.black.opacity(0.35)), lineWidth: 1.2)
                            }
                        }

                        // Weathered barn with door + loft (drive → ranch).
                        if nearFarm {
                            let scale: CGFloat = beat == .driveArrive ? 1.42 : 0.88
                            let bx = size.width * 0.56
                            let by = size.height * (0.36 - (beat == .driveArrive ? 0.05 : 0))
                            let bw = size.width * 0.24 * scale
                            let bh = size.height * 0.17 * scale
                            ctx.fill(Path(CGRect(x: bx, y: by, width: bw, height: bh)), with: .color(Color(red: 0.52, green: 0.46, blue: 0.40)))
                            // Board seams
                            for s in 0..<5 {
                                let sx = bx + bw * (0.12 + CGFloat(s) * 0.16)
                                ctx.fill(Path(CGRect(x: sx, y: by + 4, width: 1.2, height: bh - 8)), with: .color(Color.black.opacity(0.12)))
                            }
                            var roof = Path()
                            roof.move(to: CGPoint(x: bx - 8, y: by))
                            roof.addLine(to: CGPoint(x: bx + bw / 2, y: by - bh * 0.48))
                            roof.addLine(to: CGPoint(x: bx + bw + 8, y: by))
                            roof.closeSubpath()
                            ctx.fill(roof, with: .color(Color(red: 0.32, green: 0.31, blue: 0.29)))
                            // Door + loft window
                            ctx.fill(Path(roundedRect: CGRect(x: bx + bw * 0.38, y: by + bh * 0.35, width: bw * 0.24, height: bh * 0.58), cornerRadius: 2), with: .color(Color(red: 0.28, green: 0.24, blue: 0.20)))
                            // Soft hinge plates
                            ctx.fill(Path(ellipseIn: CGRect(x: bx + bw * 0.36, y: by + bh * 0.42, width: 5, height: 5)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42)))
                            ctx.fill(Path(ellipseIn: CGRect(x: bx + bw * 0.36, y: by + bh * 0.72, width: 5, height: 5)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42)))
                            ctx.fill(Path(CGRect(x: bx + bw * 0.42, y: by + bh * 0.12, width: bw * 0.16, height: bh * 0.14)), with: .color(Color(red: 0.15, green: 0.14, blue: 0.12).opacity(0.75)))
                            // Small house silhouette beside barn on arrival.
                            if beat == .driveArrive {
                                let hx = bx - bw * 0.55
                                let hy = by + bh * 0.25
                                let hw = bw * 0.42
                                let hh = bh * 0.65
                                ctx.fill(Path(CGRect(x: hx, y: hy, width: hw, height: hh)), with: .color(Color(red: 0.78, green: 0.72, blue: 0.62)))
                                var hroof = Path()
                                hroof.move(to: CGPoint(x: hx - 4, y: hy))
                                hroof.addLine(to: CGPoint(x: hx + hw / 2, y: hy - hh * 0.4))
                                hroof.addLine(to: CGPoint(x: hx + hw + 4, y: hy))
                                hroof.closeSubpath()
                                ctx.fill(hroof, with: .color(Color(red: 0.42, green: 0.28, blue: 0.22)))
                            }
                        }

                        // Gravel shoulders + two-lane asphalt (web driveScene parity).
                        var shoulder = Path()
                        shoulder.move(to: CGPoint(x: size.width * 0.30, y: size.height * 0.57))
                        shoulder.addLine(to: CGPoint(x: size.width * 0.70, y: size.height * 0.57))
                        shoulder.addLine(to: CGPoint(x: size.width * 1.08, y: size.height))
                        shoulder.addLine(to: CGPoint(x: -size.width * 0.08, y: size.height))
                        shoulder.closeSubpath()
                        ctx.fill(shoulder, with: .color(Color(red: 0.62, green: 0.58, blue: 0.48).opacity(0.85)))

                        var road = Path()
                        road.move(to: CGPoint(x: size.width * 0.36, y: size.height * 0.58))
                        road.addLine(to: CGPoint(x: size.width * 0.64, y: size.height * 0.58))
                        road.addLine(to: CGPoint(x: size.width * 1.02, y: size.height))
                        road.addLine(to: CGPoint(x: -size.width * 0.02, y: size.height))
                        road.closeSubpath()
                        ctx.fill(road, with: .color(Color(red: 0.32, green: 0.33, blue: 0.36)))

                        // Edge lines
                        for edge in [-0.28, 0.28] as [CGFloat] {
                            for i in 0..<10 {
                                let p = (CGFloat(i) + CGFloat((t * 1.1).truncatingRemainder(dividingBy: 1))) / 10
                                let y = size.height * (0.60 + p * 0.40)
                                let mid = size.width * 0.5
                                let spread = size.width * (0.08 + p * 0.38)
                                let x = mid + edge * spread
                                let w: CGFloat = 2 + p * 3
                                ctx.fill(Path(CGRect(x: x - w / 2, y: y, width: w, height: 8 + p * 10)), with: .color(Color.white.opacity(0.55)))
                            }
                        }
                        // Center dashes
                        for i in 0..<9 {
                            let p = (CGFloat(i) + CGFloat(t.truncatingRemainder(dividingBy: 1))) / 9
                            let y = size.height * (0.61 + p * 0.39)
                            let w = 5 + p * 12
                            ctx.fill(Path(CGRect(x: size.width * 0.5 - w / 2, y: y, width: w, height: 9 + p * 11)), with: .color(Color(red: 0.95, green: 0.86, blue: 0.35).opacity(0.9)))
                        }

                        // Soft rain puddles reflecting city lights.
                        if leavingCity {
                            for i in 0..<5 {
                                let px = size.width * (0.26 + CGFloat(i) * 0.12)
                                let py = size.height * (0.76 + CGFloat(i % 2) * 0.07)
                                ctx.fill(Path(ellipseIn: CGRect(x: px, y: py, width: 32, height: 9)), with: .color(Color(red: 0.55, green: 0.65, blue: 0.85).opacity(0.32)))
                            }
                        }

                        // Upstate directional post (label drawn in SwiftUI overlay).
                        if nearFarm {
                            let sx = size.width * 0.78
                            let sy = size.height * 0.41
                            ctx.fill(Path(CGRect(x: sx, y: sy, width: 4, height: size.height * 0.15)), with: .color(Color(red: 0.35, green: 0.32, blue: 0.28)))
                            ctx.fill(Path(roundedRect: CGRect(x: sx - 38, y: sy - 8, width: 80, height: 24), cornerRadius: 3), with: .color(Color(red: 0.20, green: 0.46, blue: 0.30)))
                        }

                        // Roadside fence posts + rails rushing past.
                        for i in 0..<7 {
                            let p = (CGFloat(i) + CGFloat((t * 1.45).truncatingRemainder(dividingBy: 1))) / 7
                            let y = size.height * (0.57 + p * 0.42)
                            let xL = size.width * (0.27 - p * 0.22)
                            let xR = size.width * (0.73 + p * 0.22)
                            let h = 12 + p * 32
                            let postW = 3 + p * 2.5
                            let rail = Color(red: 0.86, green: 0.82, blue: 0.74).opacity(0.7)
                            ctx.fill(Path(CGRect(x: xL, y: y, width: postW, height: h)), with: .color(rail))
                            ctx.fill(Path(CGRect(x: xR, y: y, width: postW, height: h)), with: .color(rail))
                            ctx.fill(Path(CGRect(x: xL - 6, y: y + h * 0.35, width: 14 + p * 8, height: 2)), with: .color(rail.opacity(0.85)))
                            ctx.fill(Path(CGRect(x: xR - 6, y: y + h * 0.35, width: 14 + p * 8, height: 2)), with: .color(rail.opacity(0.85)))
                        }
                    }

                    if nearFarm {
                        VStack(spacing: 2) {
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 18))
                                .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.55))
                            Text("→ \(save.farmName)")
                                .font(.custom("AvenirNext-Bold", size: 11))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color(red: 0.22, green: 0.48, blue: 0.32))
                                .clipShape(RoundedRectangle(cornerRadius: 3))
                            Text(beat == .driveArrive ? "1 mi" : "3 mi")
                                .font(.custom("AvenirNext-Medium", size: 15))
                                .foregroundStyle(.white.opacity(0.7))
                        }
                        .position(x: geo.size.width * 0.78, y: geo.size.height * 0.37)
                    }

                    // Rear-view mirror: city shrinking.
                    if leavingCity {
                        VStack(spacing: 4) {
                            Text("REAR VIEW")
                                .font(.custom("AvenirNext-Bold", size: 8))
                                .foregroundStyle(.white.opacity(0.7))
                            ZStack {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color(red: 0.14, green: 0.15, blue: 0.26).opacity(0.7))
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.white.opacity(0.55), lineWidth: 2)
                                HStack(alignment: .bottom, spacing: 3) {
                                    ForEach(0..<5, id: \.self) { i in
                                        RoundedRectangle(cornerRadius: 1)
                                            .fill(Color.white.opacity(0.32 + Double(i % 2) * 0.08))
                                            .frame(width: 9, height: 14 + CGFloat(i % 4) * 5)
                                    }
                                }
                                .padding(.bottom, 6)
                                // Soft orange sunset wash in the glass
                                LinearGradient(
                                    colors: [Color(red: 0.95, green: 0.55, blue: 0.35).opacity(0.25), Color.clear],
                                    startPoint: .top, endPoint: .bottom
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            }
                            .frame(width: 84, height: 48)
                            .shadow(color: .black.opacity(0.35), radius: 4, y: 2)
                        }
                        .position(x: geo.size.width * 0.5, y: geo.size.height * 0.17)
                    }

                    // Pink hatchback + moving boxes (web driveScene / B54).
                    ZStack {
                        // Soft under-car shadow
                        Ellipse()
                            .fill(Color.black.opacity(0.22))
                            .frame(width: 150, height: 18)
                            .offset(y: 36)

                        // Body
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [Color(red: 0.86, green: 0.38, blue: 0.46), Color(red: 0.72, green: 0.26, blue: 0.34)],
                                    startPoint: .top, endPoint: .bottom
                                )
                            )
                            .frame(width: 156, height: 46)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(Color.black.opacity(0.18), lineWidth: 1)
                            )

                        // Cabin / hatch glass
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [Color(red: 0.62, green: 0.80, blue: 0.92).opacity(0.95), Color(red: 0.40, green: 0.58, blue: 0.72).opacity(0.85)],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 86, height: 32)
                            .offset(y: -24)
                            .overlay(alignment: .leading) {
                                // Soft windshield reflection streak
                                LinearGradient(
                                    colors: [Color.white.opacity(0.35), Color.clear],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                                .frame(width: 28, height: 28)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                                .padding(4)
                            }
                            .overlay(alignment: .trailing) {
                                // Rear hatch pillar
                                Rectangle()
                                    .fill(Color(red: 0.72, green: 0.26, blue: 0.34).opacity(0.7))
                                    .frame(width: 8, height: 28)
                                    .offset(x: 4)
                            }
                            .overlay(alignment: .top) {
                                // Roof drip rail
                                Capsule()
                                    .fill(Color(red: 0.55, green: 0.55, blue: 0.58).opacity(0.7))
                                    .frame(width: 70, height: 2)
                                    .offset(y: -2)
                            }

                        // Bumper
                        Capsule()
                            .fill(Color(red: 0.55, green: 0.55, blue: 0.58))
                            .frame(width: 130, height: 7)
                            .offset(y: 18)
                        // Soft NY plate
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0.85, green: 0.88, blue: 0.92))
                            .frame(width: 36, height: 12)
                            .overlay(
                                Text("HOME")
                                    .font(.system(size: 7, weight: .bold, design: .rounded))
                                    .foregroundStyle(Color(red: 0.15, green: 0.25, blue: 0.55))
                            )
                            .offset(y: 18)

                        // Headlights + beams
                        Capsule().fill(Color(red: 1.0, green: 0.95, blue: 0.75)).frame(width: 16, height: 7).offset(x: -62, y: 6)
                        Capsule().fill(Color(red: 1.0, green: 0.95, blue: 0.75)).frame(width: 16, height: 7).offset(x: 62, y: 6)
                        Ellipse()
                            .fill(Color.yellow.opacity(beat == .driveArrive ? 0.28 : (leavingCity ? 0.20 : 0.12)))
                            .frame(width: beat == .driveArrive ? 64 : 56, height: beat == .driveArrive ? 24 : 20)
                            .offset(x: -74, y: 2)
                        Ellipse()
                            .fill(Color.yellow.opacity(beat == .driveArrive ? 0.28 : (leavingCity ? 0.20 : 0.12)))
                            .frame(width: beat == .driveArrive ? 64 : 56, height: beat == .driveArrive ? 24 : 20)
                            .offset(x: 74, y: 2)

                        // Taillights
                        Capsule().fill(Color(red: 0.85, green: 0.15, blue: 0.18)).frame(width: 12, height: 6).offset(x: -54, y: 16)
                        Capsule().fill(Color(red: 0.85, green: 0.15, blue: 0.18)).frame(width: 12, height: 6).offset(x: 54, y: 16)
                        Ellipse()
                            .fill(Color.red.opacity(nearFarm ? 0.18 : 0.08))
                            .frame(width: 28, height: 10)
                            .offset(x: -54, y: 20)
                        Ellipse()
                            .fill(Color.red.opacity(nearFarm ? 0.18 : 0.08))
                            .frame(width: 28, height: 10)
                            .offset(x: 54, y: 20)

                        // Side mirrors
                        Capsule().fill(Color(red: 0.72, green: 0.26, blue: 0.34)).frame(width: 10, height: 5).offset(x: -78, y: -8)
                        Capsule().fill(Color(red: 0.72, green: 0.26, blue: 0.34)).frame(width: 10, height: 5).offset(x: 78, y: -8)

                        // Spinning wheels
                        ForEach([-44, 44], id: \.self) { wx in
                            ZStack {
                                Circle().fill(Color(red: 0.12, green: 0.12, blue: 0.14)).frame(width: 28, height: 28)
                                Circle().stroke(Color(red: 0.45, green: 0.45, blue: 0.48), lineWidth: 3).frame(width: 22, height: 22)
                                Capsule().fill(Color(red: 0.70, green: 0.70, blue: 0.72)).frame(width: 3, height: 16)
                                Capsule().fill(Color(red: 0.70, green: 0.70, blue: 0.72)).frame(width: 16, height: 3)
                                Circle().fill(Color(red: 0.55, green: 0.55, blue: 0.58)).frame(width: 8, height: 8)
                            }
                            .rotationEffect(wheelSpin)
                            .offset(x: CGFloat(wx), y: 24)
                        }

                        // Three moving boxes on the roof rack
                        RoundedRectangle(cornerRadius: 1)
                            .fill(Color(red: 0.40, green: 0.40, blue: 0.42))
                            .frame(width: 100, height: 3)
                            .offset(y: -42)
                        ForEach(0..<3, id: \.self) { i in
                            RoundedRectangle(cornerRadius: 3)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(red: 0.78, green: 0.60, blue: 0.36), Color(red: 0.62, green: 0.46, blue: 0.28)],
                                        startPoint: .top, endPoint: .bottom
                                    )
                                )
                                .frame(width: 24, height: 18)
                                .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color.black.opacity(0.22), lineWidth: 1))
                                .overlay(alignment: .top) {
                                    Rectangle().fill(Color.black.opacity(0.15)).frame(height: 2).padding(.top, 6)
                                }
                                .offset(x: CGFloat(i - 1) * 28, y: -52 - CGFloat(i % 2) * 3)
                        }

                        // Driver silhouette
                        Circle()
                            .fill(riderSkinColor)
                            .frame(width: 15, height: 15)
                            .offset(x: -10, y: -28)
                        Capsule()
                            .fill(riderHairColor)
                            .frame(width: 17, height: 6)
                            .offset(x: -10, y: -35)
                        // Shirt peek
                        Capsule()
                            .fill(riderShirtColor)
                            .frame(width: 12, height: 8)
                            .offset(x: -10, y: -18)
                    }
                    .offset(y: -geo.size.height * 0.18 + sin(t * 6) * 2.2)
                    .shadow(color: .black.opacity(0.30), radius: 10, y: 6)

                    // Soft gravel dust near the tires on arrival.
                    if beat == .driveArrive {
                        ForEach(0..<4, id: \.self) { i in
                            Ellipse()
                                .fill(Color(red: 0.72, green: 0.66, blue: 0.55).opacity(0.38 - Double(i) * 0.07))
                                .frame(width: 26 + CGFloat(i) * 12, height: 8)
                                .offset(
                                    x: CGFloat(i - 1) * 20,
                                    y: -geo.size.height * 0.09 + sin(t * 3.2 + Double(i)) * 2.5
                                )
                        }
                        // Soft tire tread dashes on the gravel
                        ForEach(0..<6, id: \.self) { i in
                            Capsule()
                                .fill(Color(red: 0.42, green: 0.36, blue: 0.28).opacity(0.35))
                                .frame(width: 10, height: 3)
                                .offset(
                                    x: CGFloat(i - 2) * 14,
                                    y: -geo.size.height * 0.06 + CGFloat(i % 2) * 4
                                )
                        }
                    }
                }
            }
        }
        .allowsHitTesting(false)
    }

    /// Fade from drive into the weathered ranch — house, barn, pasture ready to play.
    private var ranchArrivalScene: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                // Warm map-bar sun from upper-left (world-map-render lighting)
                RadialGradient(
                    colors: [Color(red: 1.0, green: 0.94, blue: 0.72).opacity(0.62), Color(red: 0.85, green: 0.92, blue: 0.55).opacity(0.18), Color.clear],
                    center: UnitPoint(x: 0.18, y: 0.08),
                    startRadius: 8,
                    endRadius: geo.size.width * 0.85
                )
                .ignoresSafeArea()

                // Soft sun disc (upper-left)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color(red: 1.0, green: 0.96, blue: 0.78), Color(red: 1.0, green: 0.82, blue: 0.42).opacity(0.0)],
                            center: .center,
                            startRadius: 2,
                            endRadius: 40
                        )
                    )
                    .frame(width: 78, height: 78)
                    .position(x: geo.size.width * 0.16, y: geo.size.height * 0.10)
                // Soft long shadow wash toward lower-right
                LinearGradient(
                    colors: [Color.clear, Color.black.opacity(0.08)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                .allowsHitTesting(false)

                // Soft grass sway + morning dew sparkles.
                TimelineView(.animation(minimumInterval: 1 / 20)) { timeline in
                    let t = timeline.date.timeIntervalSinceReferenceDate
                    Canvas { ctx, size in
                        for i in 0..<20 {
                            let x = size.width * (0.05 + CGFloat(i) * 0.045)
                            let base = size.height * 0.72
                            let lean = sin(t * 1.6 + Double(i)) * 4
                            var blade = Path()
                            blade.move(to: CGPoint(x: x, y: base))
                            blade.addQuadCurve(to: CGPoint(x: x + lean, y: base - 18), control: CGPoint(x: x + lean * 0.5, y: base - 10))
                            ctx.stroke(blade, with: .color(Color(red: 0.28, green: 0.58, blue: 0.26).opacity(0.65)), lineWidth: 1.5)
                        }
                        for i in 0..<12 {
                            let dx = size.width * (0.1 + CGFloat(i) * 0.07)
                            let dy = size.height * (0.68 + 0.04 * sin(t + Double(i)))
                            let twinkle = 0.25 + 0.35 * abs(sin(t * 2.2 + Double(i)))
                            ctx.fill(Path(ellipseIn: CGRect(x: dx, y: dy, width: 2.5, height: 2.5)), with: .color(Color.white.opacity(twinkle)))
                        }
                        // Soft wildflower flecks (map meadow — not cartoon)
                        for i in 0..<8 {
                            let fx = size.width * (0.12 + CGFloat(i) * 0.1)
                            let fy = size.height * (0.70 + 0.03 * sin(Double(i)))
                            let petal = (i % 2 == 0)
                                ? Color(red: 0.92, green: 0.78, blue: 0.35)
                                : Color(red: 0.85, green: 0.45, blue: 0.42)
                            ctx.fill(Path(ellipseIn: CGRect(x: fx, y: fy, width: 3, height: 3)), with: .color(petal.opacity(0.7)))
                        }
                    }
                }
                .allowsHitTesting(false)

                Canvas { ctx, size in
                    // Soft distant ridge under the sky
                    var ridge = Path()
                    ridge.move(to: CGPoint(x: 0, y: size.height * 0.52))
                    for i in 0...16 {
                        let x = size.width * CGFloat(i) / 16
                        let y = size.height * (0.46 + 0.04 * sin(CGFloat(i) * 0.55))
                        ridge.addLine(to: CGPoint(x: x, y: y))
                    }
                    ridge.addLine(to: CGPoint(x: size.width, y: size.height * 0.52))
                    ridge.closeSubpath()
                    ctx.fill(ridge, with: .color(Color(red: 0.40, green: 0.58, blue: 0.36).opacity(0.55)))
                    // Dry matte emerald turf (world-map-render / HT bar — not pond-green)
                    ctx.fill(Path(CGRect(x: 0, y: size.height * 0.52, width: size.width, height: size.height * 0.48)), with: .color(Color(red: 0.34, green: 0.56, blue: 0.28)))
                    // Soft dirt patches (map path blend)
                    for i in 0..<6 {
                        let dx = size.width * (0.15 + CGFloat(i) * 0.12)
                        ctx.fill(Path(ellipseIn: CGRect(x: dx, y: size.height * 0.64, width: 36, height: 14)), with: .color(Color(red: 0.52, green: 0.42, blue: 0.28).opacity(0.22)))
                    }
                    // Soft mole hills on turf (map wildlife cue)
                    for i in 0..<3 {
                        let moleHillX = size.width * (0.22 + CGFloat(i) * 0.18)
                        let moleHillY = size.height * (0.78 + CGFloat(i % 2) * 0.04)
                        ctx.fill(Path(ellipseIn: CGRect(x: moleHillX, y: moleHillY, width: 14, height: 7)), with: .color(Color(red: 0.48, green: 0.38, blue: 0.26).opacity(0.45)))
                    }
                    // Warm earth dirt lane (soft edges)
                    var lane = Path()
                    lane.move(to: CGPoint(x: size.width * 0.38, y: size.height * 0.55))
                    lane.addLine(to: CGPoint(x: size.width * 0.62, y: size.height * 0.55))
                    lane.addLine(to: CGPoint(x: size.width * 0.85, y: size.height))
                    lane.addLine(to: CGPoint(x: size.width * 0.15, y: size.height))
                    lane.closeSubpath()
                    ctx.fill(lane, with: .color(Color(red: 0.58, green: 0.46, blue: 0.32)))
                    // Soft lane edge blend
                    ctx.stroke(lane, with: .color(Color(red: 0.42, green: 0.55, blue: 0.30).opacity(0.35)), lineWidth: 8)
                    // Soft tire tracks down the gravel lane.
                    for side in [-1.0, 1.0] {
                        var track = Path()
                        track.move(to: CGPoint(x: size.width * (0.5 + side * 0.04), y: size.height * 0.56))
                        track.addLine(to: CGPoint(x: size.width * (0.5 + side * 0.12), y: size.height * 0.98))
                        ctx.stroke(track, with: .color(Color(red: 0.48, green: 0.42, blue: 0.34).opacity(0.55)), lineWidth: 2.5)
                    }
                    // Soft gravel scatter along lane edges (map path detail)
                    for i in 0..<8 {
                        let gravelX = size.width * (0.28 + CGFloat(i) * 0.06)
                        let gravelY = size.height * (0.68 + CGFloat(i % 3) * 0.06)
                        ctx.fill(Path(ellipseIn: CGRect(x: gravelX, y: gravelY, width: 3, height: 2)), with: .color(Color(red: 0.62, green: 0.56, blue: 0.46).opacity(0.45)))
                    }
                    // Soft branch path toward house (map radial dirt)
                    var spur = Path()
                    spur.move(to: CGPoint(x: size.width * 0.55, y: size.height * 0.70))
                    spur.addQuadCurve(to: CGPoint(x: size.width * 0.68, y: size.height * 0.58), control: CGPoint(x: size.width * 0.62, y: size.height * 0.66))
                    ctx.stroke(spur, with: .color(Color(red: 0.55, green: 0.44, blue: 0.30).opacity(0.55)), lineWidth: 7)
                    // Soft stepping stones on spur (map path detail)
                    for i in 0..<4 {
                        let t = CGFloat(i) / 3.0
                        let sx = size.width * (0.55 + t * 0.12)
                        let sy = size.height * (0.70 - t * 0.11)
                        ctx.fill(Path(ellipseIn: CGRect(x: sx - 4, y: sy - 2, width: 9, height: 6)), with: .color(Color(red: 0.58, green: 0.54, blue: 0.48).opacity(0.7)))
                    }
                    // Soft moss on stepping stones (map path detail)
                    for i in 0..<3 {
                        let mossT = CGFloat(i) / 2.0
                        let mossX = size.width * (0.56 + mossT * 0.10)
                        let mossY = size.height * (0.695 - mossT * 0.09)
                        ctx.fill(Path(ellipseIn: CGRect(x: mossX, y: mossY, width: 4, height: 2.5)), with: .color(Color(red: 0.30, green: 0.48, blue: 0.28).opacity(0.55)))
                    }
                    // Soft orchard crowns along the spur (map apple trees)
                    for i in 0..<4 {
                        let ox = size.width * (0.70 + CGFloat(i) * 0.05)
                        let oy = size.height * (0.48 + CGFloat(i % 2) * 0.03)
                        ctx.fill(Path(ellipseIn: CGRect(x: ox, y: oy, width: 22, height: 16)), with: .color(Color(red: 0.32, green: 0.52, blue: 0.28).opacity(0.85)))
                        ctx.fill(Path(CGRect(x: ox + 9, y: oy + 14, width: 3, height: 10)), with: .color(Color(red: 0.40, green: 0.28, blue: 0.18)))
                        ctx.fill(Path(ellipseIn: CGRect(x: ox + 6, y: oy + 6, width: 4, height: 4)), with: .color(Color(red: 0.82, green: 0.22, blue: 0.20).opacity(0.8)))
                    }
                    // Weathered mailbox by the lane.
                    let mbx = size.width * 0.12
                    let mby = size.height * 0.58
                    ctx.fill(Path(CGRect(x: mbx + 10, y: mby, width: 4, height: size.height * 0.12)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.34)))
                    ctx.fill(Path(roundedRect: CGRect(x: mbx, y: mby - 8, width: 28, height: 16), cornerRadius: 3), with: .color(Color(red: 0.62, green: 0.24, blue: 0.22)))
                    ctx.fill(Path(CGRect(x: mbx, y: mby - 8, width: 3, height: 16)), with: .color(Color(red: 1.0, green: 0.9, blue: 0.7).opacity(0.2)))
                    // Raised flag — mail waiting for the new owner
                    ctx.fill(Path(CGRect(x: mbx + 24, y: mby - 14, width: 2, height: 12)), with: .color(Color(red: 0.75, green: 0.70, blue: 0.55)))
                    ctx.fill(Path(CGRect(x: mbx + 26, y: mby - 14, width: 8, height: 5)), with: .color(Color(red: 0.90, green: 0.75, blue: 0.25)))
                    ctx.fill(Path(CGRect(x: mbx + 22, y: mby - 2, width: 8, height: 3)), with: .color(Color(red: 0.75, green: 0.70, blue: 0.55)))
                    // Soft flower bed by mailbox (map garden cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: mbx - 6, y: mby + size.height * 0.08, width: 40, height: 10)), with: .color(Color(red: 0.32, green: 0.48, blue: 0.26).opacity(0.4)))
                    for i in 0..<5 {
                        let fx = mbx - 2 + CGFloat(i) * 8
                        ctx.fill(Path(ellipseIn: CGRect(x: fx, y: mby + size.height * 0.075, width: 6, height: 5)), with: .color(Color(red: 0.85, green: 0.40 + Double(i % 3) * 0.12, blue: 0.50).opacity(0.6)))
                    }
                    // Soft mailbox flag raised (map homestead cue)
                    var mailboxFlag = Path()
                    mailboxFlag.move(to: CGPoint(x: mbx + 26, y: mby - 4))
                    mailboxFlag.addLine(to: CGPoint(x: mbx + 34, y: mby - 8))
                    mailboxFlag.addLine(to: CGPoint(x: mbx + 26, y: mby))
                    mailboxFlag.closeSubpath()
                    ctx.fill(mailboxFlag, with: .color(Color(red: 0.85, green: 0.55, blue: 0.15).opacity(0.9)))
                    // Soft address plaque on mailbox post (map homestead cue)
                    let mailboxPlaqueX = mbx + 8
                    let mailboxPlaqueY = mby + 6
                    ctx.fill(Path(roundedRect: CGRect(x: mailboxPlaqueX, y: mailboxPlaqueY, width: 10, height: 5), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.48, blue: 0.32).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: mailboxPlaqueX + 1.5, y: mailboxPlaqueY + 2, width: 7, height: 1)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.18).opacity(0.55)))
                    // Soft tire planter by mailbox (map homestead cue)
                    let tirePlanterX = mbx + 32
                    let tirePlanterY = mby + size.height * 0.06
                    ctx.fill(Path(ellipseIn: CGRect(x: tirePlanterX, y: tirePlanterY, width: 16, height: 10)), with: .color(Color(red: 0.22, green: 0.20, blue: 0.18).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: tirePlanterX + 3, y: tirePlanterY + 1, width: 10, height: 6)), with: .color(Color(red: 0.32, green: 0.48, blue: 0.26).opacity(0.75)))
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: tirePlanterX + 4 + CGFloat(i) * 3, y: tirePlanterY - 1, width: 4, height: 4)), with: .color(Color(red: 0.90, green: 0.45 + Double(i) * 0.1, blue: 0.55).opacity(0.75)))
                    }
                    // Soft ladybug on tire planter leaf (map wildlife cue)
                    let tireLadybugX = tirePlanterX + 6
                    let tireLadybugY = tirePlanterY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: tireLadybugX, y: tireLadybugY, width: 3.5, height: 2.5)), with: .color(Color(red: 0.85, green: 0.18, blue: 0.15).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: tireLadybugX + 0.5, y: tireLadybugY + 0.3, width: 1.2, height: 1)), with: .color(Color.black.opacity(0.55)))
                    // Soft newspaper rolled in mailbox (map homestead cue)
                    let mailboxPaperX = mbx + 4
                    let mailboxPaperY = mby - 4
                    ctx.fill(Path(roundedRect: CGRect(x: mailboxPaperX, y: mailboxPaperY, width: 14, height: 4), cornerRadius: 1), with: .color(Color(red: 0.85, green: 0.82, blue: 0.75).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: mailboxPaperX + 1, y: mailboxPaperY + 1, width: 8, height: 1)), with: .color(Color(red: 0.40, green: 0.40, blue: 0.45).opacity(0.4)))
                    // Soft butterfly over mailbox flowers (map wildlife cue)
                    let mailboxButterflyX = mbx + 8
                    let mailboxButterflyY = mby + size.height * 0.055
                    ctx.fill(Path(ellipseIn: CGRect(x: mailboxButterflyX, y: mailboxButterflyY, width: 5, height: 3)), with: .color(Color(red: 0.85, green: 0.55, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: mailboxButterflyX + 4, y: mailboxButterflyY, width: 5, height: 3)), with: .color(Color(red: 0.85, green: 0.55, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: mailboxButterflyX + 4, y: mailboxButterflyY + 1, width: 1.5, height: 2)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.18).opacity(0.7)))

                    // Farm gate at lane entrance — hinged panels ajar (welcome home).
                    let postH = size.height * 0.18
                    let postY = size.height * 0.52
                    let leftPostX = size.width * 0.34
                    let rightPostX = size.width * 0.64
                    ctx.fill(Path(CGRect(x: leftPostX, y: postY, width: 8, height: postH)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24)))
                    ctx.fill(Path(CGRect(x: rightPostX, y: postY, width: 8, height: postH)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24)))
                    ctx.fill(Path(CGRect(x: leftPostX, y: postY, width: rightPostX - leftPostX + 8, height: 6)), with: .color(Color(red: 0.52, green: 0.40, blue: 0.26)))
                    // Soft UL light edge on crossbeam
                    ctx.fill(Path(CGRect(x: leftPostX, y: postY, width: rightPostX - leftPostX + 8, height: 2)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.7).opacity(0.25)))
                    // Left gate panel swung open
                    var leftGate = Path()
                    leftGate.move(to: CGPoint(x: leftPostX + 8, y: postY + 12))
                    leftGate.addLine(to: CGPoint(x: leftPostX - size.width * 0.06, y: postY + 18))
                    leftGate.addLine(to: CGPoint(x: leftPostX - size.width * 0.06, y: postY + postH - 4))
                    leftGate.addLine(to: CGPoint(x: leftPostX + 8, y: postY + postH - 8))
                    leftGate.closeSubpath()
                    ctx.fill(leftGate, with: .color(Color(red: 0.52, green: 0.44, blue: 0.32).opacity(0.9)))
                    // Right gate panel swung open
                    var rightGate = Path()
                    rightGate.move(to: CGPoint(x: rightPostX, y: postY + 12))
                    rightGate.addLine(to: CGPoint(x: rightPostX + size.width * 0.06, y: postY + 18))
                    rightGate.addLine(to: CGPoint(x: rightPostX + size.width * 0.06, y: postY + postH - 4))
                    rightGate.addLine(to: CGPoint(x: rightPostX, y: postY + postH - 8))
                    rightGate.closeSubpath()
                    ctx.fill(rightGate, with: .color(Color(red: 0.52, green: 0.44, blue: 0.32).opacity(0.9)))
                    // Hanging farm sign
                    ctx.fill(Path(roundedRect: CGRect(x: size.width * 0.40, y: postY + 10, width: size.width * 0.18, height: 22), cornerRadius: 3), with: .color(Color(red: 0.62, green: 0.28, blue: 0.22)))
                    ctx.fill(Path(roundedRect: CGRect(x: size.width * 0.40, y: postY + 10, width: size.width * 0.18, height: 4), cornerRadius: 2), with: .color(Color(red: 1.0, green: 0.9, blue: 0.7).opacity(0.2)))
                    // Soft gate latch on right post
                    ctx.fill(Path(ellipseIn: CGRect(x: rightPostX - 4, y: postY + postH * 0.45, width: 10, height: 8)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48)))
                    ctx.fill(Path(CGRect(x: rightPostX + 4, y: postY + postH * 0.48, width: 8, height: 2.5)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38)))
                    // Soft hinge bolts on gate posts (map ranch cue)
                    let leftHingeBoltX = leftPostX + 6
                    let leftHingeBoltY = postY + 14
                    let rightHingeBoltX = rightPostX
                    let rightHingeBoltY = postY + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: leftHingeBoltX, y: leftHingeBoltY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: leftHingeBoltX, y: leftHingeBoltY + postH * 0.45, width: 3.5, height: 3.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rightHingeBoltX, y: rightHingeBoltY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rightHingeBoltX, y: rightHingeBoltY + postH * 0.45, width: 3.5, height: 3.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.9)))
                    // Soft gate post finials (map ranch cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: leftPostX - 1, y: postY - 5, width: 10, height: 6)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rightPostX - 1, y: postY - 5, width: 10, height: 6)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.9)))
                    // Soft welcome flag on right post (map homestead cue)
                    var welcomeFlag = Path()
                    welcomeFlag.move(to: CGPoint(x: rightPostX + 8, y: postY + 4))
                    welcomeFlag.addLine(to: CGPoint(x: rightPostX + 22, y: postY + 8))
                    welcomeFlag.addLine(to: CGPoint(x: rightPostX + 8, y: postY + 12))
                    welcomeFlag.closeSubpath()
                    ctx.fill(welcomeFlag, with: .color(Color(red: 0.85, green: 0.30, blue: 0.22).opacity(0.8)))
                    // Soft gate number plate on left post (map homestead cue)
                    let gateNumberPlateX = leftPostX - 6
                    let gateNumberPlateY = postY + postH * 0.35
                    ctx.fill(Path(roundedRect: CGRect(x: gateNumberPlateX, y: gateNumberPlateY, width: 8, height: 6), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.50, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: gateNumberPlateX + 1.5, y: gateNumberPlateY + 2, width: 5, height: 1.5)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.18).opacity(0.55)))
                    // Soft gate chain loop on latch (map ranch cue)
                    let gateChainLoopX = rightPostX + 6
                    let gateChainLoopY = postY + postH * 0.48
                    ctx.stroke(Path(ellipseIn: CGRect(x: gateChainLoopX, y: gateChainLoopY, width: 6, height: 5)), with: .color(Color(red: 0.45, green: 0.45, blue: 0.48).opacity(0.75)), lineWidth: 1.4)
                    // Soft lantern on left gate post (map homestead cue)
                    ctx.fill(Path(CGRect(x: leftPostX - 2, y: postY - 10, width: 12, height: 10)), with: .color(Color(red: 0.35, green: 0.32, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: leftPostX, y: postY - 8, width: 8, height: 6)), with: .color(Color(red: 1.0, green: 0.85, blue: 0.45).opacity(0.7)))
                    // Soft path lamp along lane (map homestead cue)
                    let plx = size.width * 0.48
                    let ply = size.height * 0.62
                    ctx.fill(Path(CGRect(x: plx, y: ply, width: 2.5, height: 18)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: plx - 3, y: ply - 6, width: 9, height: 8)), with: .color(Color(red: 1.0, green: 0.88, blue: 0.55).opacity(0.65)))
                    // Soft second path lamp farther down lane (map homestead cue)
                    let plx2 = size.width * 0.58
                    let ply2 = size.height * 0.72
                    ctx.fill(Path(CGRect(x: plx2, y: ply2, width: 2.5, height: 16)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: plx2 - 3, y: ply2 - 5, width: 8, height: 7)), with: .color(Color(red: 1.0, green: 0.88, blue: 0.55).opacity(0.55)))
                    // Soft gravel scatter under path lamps (map lane cue)
                    for i in 0..<6 {
                        let laneGravelX = size.width * (0.46 + CGFloat(i) * 0.025)
                        let laneGravelY = size.height * (0.655 + CGFloat(i % 2) * 0.01)
                        ctx.fill(Path(ellipseIn: CGRect(x: laneGravelX, y: laneGravelY, width: 3, height: 2)), with: .color(Color(red: 0.62, green: 0.58, blue: 0.50).opacity(0.55)))
                    }
                    // Weathered barn
                    let bx = size.width * 0.18
                    let by = size.height * 0.28
                    let bw = size.width * 0.38
                    let bh = size.height * 0.32
                    // Weathered barn — map-bar timber + faded red wash (lost its red, still warm)
                    ctx.fill(Path(CGRect(x: bx, y: by, width: bw, height: bh)), with: .color(Color(red: 0.58, green: 0.42, blue: 0.34)))
                    ctx.fill(Path(CGRect(x: bx + 4, y: by + 4, width: bw - 8, height: bh * 0.35)), with: .color(Color(red: 0.62, green: 0.38, blue: 0.30).opacity(0.35)))
                    var roof = Path()
                    roof.move(to: CGPoint(x: bx - 10, y: by))
                    roof.addLine(to: CGPoint(x: bx + bw / 2, y: by - size.height * 0.12))
                    roof.addLine(to: CGPoint(x: bx + bw + 10, y: by))
                    roof.closeSubpath()
                    ctx.fill(roof, with: .color(Color(red: 0.32, green: 0.30, blue: 0.28)))
                    // Soft upper-left light edge on barn
                    ctx.fill(Path(CGRect(x: bx, y: by, width: 6, height: bh)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.7).opacity(0.18)))
                    // Weather vane on the barn peak.
                    let vx = bx + bw / 2
                    let vy = by - size.height * 0.12
                    ctx.fill(Path(CGRect(x: vx - 1, y: vy, width: 2, height: 14)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38)))
                    var vane = Path()
                    vane.move(to: CGPoint(x: vx, y: vy + 2))
                    vane.addLine(to: CGPoint(x: vx + 10, y: vy + 5))
                    vane.addLine(to: CGPoint(x: vx, y: vy + 8))
                    vane.closeSubpath()
                    ctx.fill(vane, with: .color(Color(red: 0.72, green: 0.28, blue: 0.24).opacity(0.9)))
                    // Soft barn cupola under vane (map ranch cue)
                    ctx.fill(Path(roundedRect: CGRect(x: vx - 6, y: vy + 10, width: 12, height: 8), cornerRadius: 1), with: .color(Color(red: 0.40, green: 0.36, blue: 0.32).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: vx - 2, y: vy + 12, width: 4, height: 4)), with: .color(Color(red: 0.55, green: 0.70, blue: 0.85).opacity(0.35)))
                    // Barn door ajar (dark opening — waiting for the player).
                    let doorW = bw * 0.28
                    let doorH = bh * 0.55
                    ctx.fill(Path(CGRect(x: bx + bw * 0.36, y: by + bh - doorH, width: doorW, height: doorH)), with: .color(Color(red: 0.18, green: 0.14, blue: 0.12).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: bx + bw * 0.36 + doorW, y: by + bh - doorH, width: 5, height: doorH)), with: .color(Color(red: 0.42, green: 0.36, blue: 0.30)))
                    // Soft loft window above the door.
                    ctx.fill(Path(CGRect(x: bx + bw * 0.42, y: by + bh * 0.18, width: bw * 0.12, height: bh * 0.12)), with: .color(Color(red: 0.22, green: 0.20, blue: 0.18).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: bx + bw * 0.44, y: by + bh * 0.20, width: bw * 0.08, height: bh * 0.08)), with: .color(Color(red: 1.0, green: 0.90, blue: 0.55).opacity(0.35)))
                    // Soft barn side window (map ranch cue)
                    ctx.fill(Path(CGRect(x: bx + bw * 0.08, y: by + bh * 0.28, width: bw * 0.10, height: bh * 0.10)), with: .color(Color(red: 0.20, green: 0.18, blue: 0.16).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: bx + bw * 0.095, y: by + bh * 0.295, width: bw * 0.07, height: bh * 0.07)), with: .color(Color(red: 1.0, green: 0.88, blue: 0.50).opacity(0.28)))
                    // Soft loft pulley + hay hook (map ranch cue)
                    let loftPulleyX = bx + bw * 0.55
                    let loftPulleyY = by + bh * 0.12
                    ctx.fill(Path(ellipseIn: CGRect(x: loftPulleyX, y: loftPulleyY, width: 6, height: 6)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: loftPulleyX + 2.5, y: loftPulleyY + 5, width: 1.5, height: 10)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.7)))
                    // Soft loft ladder rails (map ranch cue)
                    let loftLadderX = bx + bw * 0.08
                    let loftLadderY = by + bh * 0.22
                    ctx.fill(Path(CGRect(x: loftLadderX, y: loftLadderY, width: 2, height: bh * 0.55)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: loftLadderX + 8, y: loftLadderY, width: 2, height: bh * 0.55)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.8)))
                    for rung in 0..<5 {
                        ctx.fill(Path(CGRect(x: loftLadderX, y: loftLadderY + CGFloat(rung) * 10, width: 10, height: 1.5)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.75)))
                    }
                    // Soft horseshoe above barn door (map ranch cue)
                    ctx.stroke(Path(ellipseIn: CGRect(x: bx + bw * 0.42, y: by + bh * 0.38, width: bw * 0.12, height: bh * 0.10)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.75)), lineWidth: 2)
                    // Soft hay spill from loft (map ranch cue)
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: bx + bw * 0.40 + CGFloat(i) * 5, y: by + bh * 0.30 + CGFloat(i % 2), width: 6, height: 3)), with: .color(Color(red: 0.82, green: 0.70, blue: 0.35).opacity(0.55)))
                    }
                    // Chimney + soft morning smoke
                    let chx = bx + bw * 0.72
                    ctx.fill(Path(CGRect(x: chx, y: by - size.height * 0.08, width: 10, height: size.height * 0.1)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.36)))
                    // Soft chimney pot cap (map homestead cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: chx - 1, y: by - size.height * 0.09, width: 12, height: 5)), with: .color(Color(red: 0.40, green: 0.36, blue: 0.32).opacity(0.9)))
                    for i in 0..<5 {
                        let smokeY = by - size.height * (0.10 + CGFloat(i) * 0.028)
                        ctx.fill(Path(ellipseIn: CGRect(x: chx - 2 + CGFloat(i) * 1.5, y: smokeY, width: 12 + CGFloat(i) * 4, height: 7)), with: .color(Color.white.opacity(0.20 - Double(i) * 0.03)))
                    }
                    // Soft swallow nesting under barn eave (map wildlife cue)
                    let barnSwallowNestX = bx + bw * 0.18
                    let barnSwallowNestY = by + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: barnSwallowNestX, y: barnSwallowNestY, width: 8, height: 5)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: barnSwallowNestX + 2, y: barnSwallowNestY - 3, width: 5, height: 3.5)), with: .color(Color(red: 0.28, green: 0.32, blue: 0.40).opacity(0.85)))
                    // House
                    let hx = size.width * 0.62
                    let hy = size.height * 0.36
                    ctx.fill(Path(CGRect(x: hx, y: hy, width: size.width * 0.22, height: size.height * 0.22)), with: .color(Color(red: 0.88, green: 0.82, blue: 0.72)))
                    // Soft map-bar shadow under house
                    ctx.fill(Path(ellipseIn: CGRect(x: hx - 4, y: hy + size.height * 0.20, width: size.width * 0.26, height: 10)), with: .color(Color.black.opacity(0.12)))
                    // Lit morning window + porch door
                    ctx.fill(Path(CGRect(x: hx + size.width * 0.05, y: hy + size.height * 0.06, width: size.width * 0.06, height: size.height * 0.05)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.55).opacity(0.9)))
                    ctx.fill(Path(roundedRect: CGRect(x: hx + size.width * 0.12, y: hy + size.height * 0.10, width: size.width * 0.045, height: size.height * 0.10), cornerRadius: 2), with: .color(Color(red: 0.42, green: 0.28, blue: 0.22)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.145, y: hy + size.height * 0.145, width: 3, height: 3)), with: .color(Color(red: 0.85, green: 0.75, blue: 0.35)))
                    // Soft welcome mat at door (map homestead cue)
                    ctx.fill(Path(roundedRect: CGRect(x: hx + size.width * 0.115, y: hy + size.height * 0.195, width: size.width * 0.055, height: 4), cornerRadius: 1), with: .color(Color(red: 0.45, green: 0.28, blue: 0.22).opacity(0.85)))
                    // Soft porch boot pair by mat (map homestead cue)
                    let porchBootX = hx + size.width * 0.10
                    let porchBootY = hy + size.height * 0.195
                    ctx.fill(Path(roundedRect: CGRect(x: porchBootX, y: porchBootY, width: 5, height: 7), cornerRadius: 1), with: .color(Color(red: 0.35, green: 0.28, blue: 0.22).opacity(0.9)))
                    ctx.fill(Path(roundedRect: CGRect(x: porchBootX + 6, y: porchBootY, width: 5, height: 7), cornerRadius: 1), with: .color(Color(red: 0.35, green: 0.28, blue: 0.22).opacity(0.9)))
                    // Soft kettle on porch step (map homestead cue)
                    let kettleX = hx + size.width * 0.09
                    let kettleY = hy + size.height * 0.188
                    ctx.fill(Path(ellipseIn: CGRect(x: kettleX, y: kettleY, width: 8, height: 6)), with: .color(Color(red: 0.35, green: 0.38, blue: 0.42).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: kettleX + 7, y: kettleY + 1, width: 5, height: 2)), with: .color(Color(red: 0.35, green: 0.38, blue: 0.42).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: kettleX + 2, y: kettleY - 3, width: 2, height: 3)), with: .color(Color(red: 0.30, green: 0.32, blue: 0.36).opacity(0.8)))
                    // Soft broom by porch (map homestead cue)
                    let broomX = hx + size.width * 0.02
                    let broomY = hy + size.height * 0.12
                    ctx.fill(Path(CGRect(x: broomX, y: broomY, width: 2, height: 18)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: broomX - 3, y: broomY + 16, width: 8, height: 6)), with: .color(Color(red: 0.70, green: 0.58, blue: 0.30).opacity(0.85)))
                    // Soft dustpan beside porch broom (map homestead cue)
                    let porchDustpanX = broomX + 6
                    let porchDustpanY = broomY + 14
                    ctx.fill(Path(roundedRect: CGRect(x: porchDustpanX, y: porchDustpanY, width: 8, height: 5), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: porchDustpanX + 6, y: porchDustpanY - 4, width: 2, height: 6)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.8)))
                    // Soft dust sweep pile by dustpan (map homestead cue)
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: porchDustpanX - 2 + CGFloat(i) * 2, y: porchDustpanY + 5, width: 2.5, height: 1.5)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.38).opacity(0.45)))
                    }
                    // Soft porch geranium pots (map homestead cue)
                    for i in 0..<2 {
                        let porchPotX = hx + size.width * (0.04 + CGFloat(i) * 0.08)
                        let porchPotY = hy + size.height * 0.175
                        ctx.fill(Path(roundedRect: CGRect(x: porchPotX, y: porchPotY, width: 7, height: 6), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.28, blue: 0.22).opacity(0.85)))
                        ctx.fill(Path(ellipseIn: CGRect(x: porchPotX + 1, y: porchPotY - 3, width: 5, height: 5)), with: .color(Color(red: 0.85, green: 0.25, blue: 0.30).opacity(0.8)))
                    }
                    // Soft window box under lit window (map homestead cue)
                    ctx.fill(Path(CGRect(x: hx + size.width * 0.045, y: hy + size.height * 0.11, width: size.width * 0.07, height: 4)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.22).opacity(0.85)))
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.05 + CGFloat(i) * 6, y: hy + size.height * 0.095, width: 5, height: 5)), with: .color(Color(red: 0.85, green: 0.40 + Double(i % 3) * 0.1, blue: 0.55).opacity(0.75)))
                    }
                    var hRoof = Path()
                    hRoof.move(to: CGPoint(x: hx - 6, y: hy))
                    hRoof.addLine(to: CGPoint(x: hx + size.width * 0.11, y: hy - size.height * 0.08))
                    hRoof.addLine(to: CGPoint(x: hx + size.width * 0.22 + 6, y: hy))
                    hRoof.closeSubpath()
                    ctx.fill(hRoof, with: .color(Color(red: 0.62, green: 0.32, blue: 0.26))) // map terracotta wash
                    // Soft morning mist along the gravel lane.
                    for i in 0..<5 {
                        let mxMist = size.width * (0.25 + CGFloat(i) * 0.1)
                        ctx.fill(Path(ellipseIn: CGRect(x: mxMist, y: size.height * 0.56, width: 40, height: 12)), with: .color(Color.white.opacity(0.12)))
                    }
                    // Soft cloud shadow on turf (map light cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.55, y: size.height * 0.48, width: size.width * 0.22, height: 28)), with: .color(Color.black.opacity(0.06)))
                    // Soft distant windmill (map rural cue)
                    let wmx = size.width * 0.78
                    let wmy = size.height * 0.34
                    ctx.fill(Path(CGRect(x: wmx - 1.5, y: wmy, width: 3, height: 28)), with: .color(Color(red: 0.50, green: 0.46, blue: 0.40).opacity(0.7)))
                    for a in [0.0, 1.57, 3.14, 4.71] {
                        var blade = Path()
                        blade.move(to: CGPoint(x: wmx, y: wmy + 4))
                        blade.addLine(to: CGPoint(x: wmx + cos(a) * 12, y: wmy + 4 + sin(a) * 12))
                        ctx.stroke(blade, with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.55)), lineWidth: 2)
                    }
                    // Soft windmill ladder rungs (map rural cue)
                    let windmillLadderX = wmx + 2
                    let windmillLadderY = wmy + 8
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: windmillLadderX, y: windmillLadderY + CGFloat(i) * 4.5, width: 5, height: 1.2)), with: .color(Color(red: 0.48, green: 0.44, blue: 0.38).opacity(0.55)))
                    }
                    // Soft distant water tower (map rural cue)
                    let waterTowerX = size.width * 0.90
                    let waterTowerY = size.height * 0.30
                    ctx.fill(Path(CGRect(x: waterTowerX - 1, y: waterTowerY + 8, width: 2, height: 22)), with: .color(Color(red: 0.48, green: 0.45, blue: 0.40).opacity(0.65)))
                    ctx.fill(Path(CGRect(x: waterTowerX + 4, y: waterTowerY + 8, width: 2, height: 22)), with: .color(Color(red: 0.48, green: 0.45, blue: 0.40).opacity(0.65)))
                    ctx.fill(Path(ellipseIn: CGRect(x: waterTowerX - 4, y: waterTowerY, width: 14, height: 12)), with: .color(Color(red: 0.55, green: 0.28, blue: 0.22).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: waterTowerX + 1, y: waterTowerY - 6, width: 2, height: 6)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.6)))
                    // Soft power lines toward water tower (map rural cue)
                    var powerLine = Path()
                    powerLine.move(to: CGPoint(x: size.width * 0.80, y: size.height * 0.36))
                    powerLine.addQuadCurve(to: CGPoint(x: waterTowerX, y: waterTowerY + 10), control: CGPoint(x: size.width * 0.86, y: size.height * 0.34))
                    ctx.stroke(powerLine, with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.35)), lineWidth: 1)
                    // Soft tractor silhouette in far pasture (map rural cue)
                    let trx = size.width * 0.84
                    let tryY = size.height * 0.50
                    ctx.fill(Path(roundedRect: CGRect(x: trx, y: tryY, width: 22, height: 10), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.22, blue: 0.18).opacity(0.75)))
                    ctx.fill(Path(ellipseIn: CGRect(x: trx - 2, y: tryY + 4, width: 12, height: 12)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: trx + 12, y: tryY + 6, width: 8, height: 8)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: trx + 4, y: tryY - 6, width: 10, height: 7)), with: .color(Color(red: 0.50, green: 0.20, blue: 0.16).opacity(0.7)))
                    // Soft hay field rows beyond tractor (map crop cue)
                    for i in 0..<4 {
                        var hayRow = Path()
                        hayRow.move(to: CGPoint(x: size.width * 0.82, y: size.height * (0.545 + CGFloat(i) * 0.012)))
                        hayRow.addLine(to: CGPoint(x: size.width * 0.98, y: size.height * (0.550 + CGFloat(i) * 0.012)))
                        ctx.stroke(hayRow, with: .color(Color(red: 0.72, green: 0.62, blue: 0.35).opacity(0.4)), lineWidth: 2)
                    }
                    // Soft distant hub ring (map town cue — faint, far mid)
                    ctx.stroke(Path(ellipseIn: CGRect(x: size.width * 0.42, y: size.height * 0.38, width: size.width * 0.16, height: size.height * 0.08)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.25)), lineWidth: 1.5)
                    for i in 0..<5 {
                        let a = Double(i) / 5.0 * .pi * 2
                        let hx = size.width * 0.50 + cos(a) * size.width * 0.06
                        let hy = size.height * 0.42 + sin(a) * size.height * 0.028
                        ctx.fill(Path(CGRect(x: hx, y: hy, width: 4, height: 5)), with: .color(Color(red: 0.68, green: 0.32, blue: 0.26).opacity(0.35)))
                    }
                    // Soft evergreen cluster (map forest density, far right)
                    for i in 0..<4 {
                        let ex = size.width * (0.88 + CGFloat(i) * 0.025)
                        let ey = size.height * (0.40 + CGFloat(i % 2) * 0.03)
                        var cone = Path()
                        cone.move(to: CGPoint(x: ex, y: ey))
                        cone.addLine(to: CGPoint(x: ex + 7, y: ey + 22))
                        cone.addLine(to: CGPoint(x: ex - 7, y: ey + 22))
                        cone.closeSubpath()
                        ctx.fill(cone, with: .color(Color(red: 0.18, green: 0.42, blue: 0.28).opacity(0.9)))
                        ctx.fill(Path(CGRect(x: ex - 1.5, y: ey + 20, width: 3, height: 6)), with: .color(Color(red: 0.35, green: 0.25, blue: 0.16)))
                    }
                    // Soft rock outcrop (map hillside cue — not vignette mountain)
                    var rock = Path()
                    rock.move(to: CGPoint(x: size.width * 0.02, y: size.height * 0.50))
                    rock.addLine(to: CGPoint(x: size.width * 0.08, y: size.height * 0.42))
                    rock.addLine(to: CGPoint(x: size.width * 0.14, y: size.height * 0.48))
                    rock.addLine(to: CGPoint(x: size.width * 0.12, y: size.height * 0.52))
                    rock.closeSubpath()
                    ctx.fill(rock, with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.05, y: size.height * 0.44, width: 10, height: 6)), with: .color(Color(red: 0.35, green: 0.32, blue: 0.30).opacity(0.5))) // soft cave notch
                    // Soft lichen patches on rock (map hillside cue)
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: size.width * (0.04 + CGFloat(i) * 0.025), y: size.height * (0.46 + CGFloat(i % 2) * 0.015), width: 5, height: 3)), with: .color(Color(red: 0.45, green: 0.55, blue: 0.30).opacity(0.55)))
                    }
                    // Soft wooden pier stub (map dock cue)
                    ctx.fill(Path(CGRect(x: size.width * 0.01, y: size.height * 0.51, width: size.width * 0.08, height: 4)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.7)))
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: size.width * (0.02 + CGFloat(i) * 0.02), y: size.height * 0.515, width: 2, height: 8)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.6)))
                    }
                    // Soft mooring cleat on pier stub (map dock cue)
                    let pierCleatX = size.width * 0.04
                    let pierCleatY = size.height * 0.505
                    ctx.fill(Path(roundedRect: CGRect(x: pierCleatX, y: pierCleatY, width: 6, height: 3), cornerRadius: 1), with: .color(Color(red: 0.45, green: 0.45, blue: 0.48).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: pierCleatX + 1, y: pierCleatY - 2, width: 1.5, height: 3)), with: .color(Color(red: 0.40, green: 0.40, blue: 0.44).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: pierCleatX + 3.5, y: pierCleatY - 2, width: 1.5, height: 3)), with: .color(Color(red: 0.40, green: 0.40, blue: 0.44).opacity(0.8)))
                    // Soft coiled dock line on pier (map dock cue)
                    let pierDockLineX = size.width * 0.055
                    let pierDockLineY = size.height * 0.508
                    ctx.stroke(Path(ellipseIn: CGRect(x: pierDockLineX, y: pierDockLineY, width: 7, height: 5)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.7)), lineWidth: 1.5)
                    // Soft sand tongue from pier (map coast→farm)
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.00, y: size.height * 0.505, width: size.width * 0.14, height: 18)), with: .color(Color(red: 0.86, green: 0.78, blue: 0.58).opacity(0.35)))
                    // Soft crab on sand tongue (map wildlife cue)
                    let sandCrabX = size.width * 0.06
                    let sandCrabY = size.height * 0.515
                    ctx.fill(Path(ellipseIn: CGRect(x: sandCrabX, y: sandCrabY, width: 5, height: 3.5)), with: .color(Color(red: 0.85, green: 0.40, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: sandCrabX - 2, y: sandCrabY + 1, width: 2, height: 1)), with: .color(Color(red: 0.80, green: 0.35, blue: 0.25).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: sandCrabX + 5, y: sandCrabY + 1, width: 2, height: 1)), with: .color(Color(red: 0.80, green: 0.35, blue: 0.25).opacity(0.7)))
                    // Soft seashell on sand (map coast cue)
                    let seashellX = size.width * 0.09
                    let seashellY = size.height * 0.512
                    ctx.fill(Path(ellipseIn: CGRect(x: seashellX, y: seashellY, width: 4, height: 3)), with: .color(Color(red: 0.92, green: 0.85, blue: 0.75).opacity(0.8)))
                    // Soft driftwood stick on sand tongue (map coast cue)
                    let driftwoodStickX = size.width * 0.025
                    let driftwoodStickY = size.height * 0.522
                    ctx.fill(Path(roundedRect: CGRect(x: driftwoodStickX, y: driftwoodStickY, width: 14, height: 2.5), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.75)))
                    ctx.fill(Path(CGRect(x: driftwoodStickX + 10, y: driftwoodStickY - 2, width: 2, height: 5)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.25).opacity(0.65)))
                    // Soft sand dollar near driftwood (map coast cue)
                    let sandDollarX = size.width * 0.07
                    let sandDollarY = size.height * 0.525
                    ctx.fill(Path(ellipseIn: CGRect(x: sandDollarX, y: sandDollarY, width: 5, height: 4.5)), with: .color(Color(red: 0.88, green: 0.82, blue: 0.70).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: sandDollarX + 2, y: sandDollarY + 0.5, width: 1, height: 3.5)), with: .color(Color(red: 0.70, green: 0.62, blue: 0.50).opacity(0.45)))
                    // Soft kelp strand on sand tongue (map coast cue)
                    let sandKelpStrandX = size.width * 0.04
                    let sandKelpStrandY = size.height * 0.528
                    ctx.stroke({
                        var kelp = Path()
                        kelp.move(to: CGPoint(x: sandKelpStrandX, y: sandKelpStrandY))
                        kelp.addQuadCurve(to: CGPoint(x: sandKelpStrandX + 10, y: sandKelpStrandY + 2), control: CGPoint(x: sandKelpStrandX + 5, y: sandKelpStrandY - 3))
                        return kelp
                    }(), with: .color(Color(red: 0.28, green: 0.45, blue: 0.30).opacity(0.65)), lineWidth: 1.5)
                    // Soft sand crab shell near kelp (map coast cue)
                    let sandCrabShellX = sandKelpStrandX + 12
                    let sandCrabShellY = sandKelpStrandY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandCrabShellX, y: sandCrabShellY, width: 6, height: 4)), with: .color(Color(red: 0.78, green: 0.52, blue: 0.38).opacity(0.75)))
                    ctx.stroke(Path(ellipseIn: CGRect(x: sandCrabShellX + 1, y: sandCrabShellY + 0.5, width: 4, height: 3)), with: .color(Color(red: 0.65, green: 0.40, blue: 0.28).opacity(0.55)), lineWidth: 0.8)
                    // Soft driftwood peg near crab shell (map coast cue)
                    let sandDriftwoodPegX = sandCrabShellX + 8
                    let sandDriftwoodPegY = sandCrabShellY - 1
                    ctx.fill(Path(roundedRect: CGRect(x: sandDriftwoodPegX, y: sandDriftwoodPegY, width: 9, height: 2.2), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.75)))
                    // Soft sea glass chip by driftwood (map coast cue)
                    let sandSeaGlassChipX = sandDriftwoodPegX + 10
                    let sandSeaGlassChipY = sandDriftwoodPegY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandSeaGlassChipX, y: sandSeaGlassChipY, width: 3.5, height: 2.5)), with: .color(Color(red: 0.45, green: 0.72, blue: 0.62).opacity(0.7)))
                    // Soft barnacle cluster on driftwood (map coast cue)
                    let sandBarnacleClusterX = sandDriftwoodPegX + 2
                    let sandBarnacleClusterY = sandDriftwoodPegY - 2
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: sandBarnacleClusterX + CGFloat(i) * 2, y: sandBarnacleClusterY + CGFloat(i % 2), width: 2, height: 1.8)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.60).opacity(0.7)))
                    }
                    // Soft wet sand ripple arcs (map coast cue)
                    let sandWetRippleX = sandSeaGlassChipX - 4
                    let sandWetRippleY = sandSeaGlassChipY + 3
                    for i in 0..<3 {
                        ctx.stroke(Path(ellipseIn: CGRect(x: sandWetRippleX + CGFloat(i), y: sandWetRippleY + CGFloat(i) * 1.2, width: 8 - CGFloat(i) * 1.5, height: 2)), with: .color(Color(red: 0.55, green: 0.58, blue: 0.52).opacity(0.35)), lineWidth: 0.8)
                    }
                    // Soft foam fleck near ripples (map coast cue)
                    let sandFoamFleckX = sandWetRippleX + 6
                    let sandFoamFleckY = sandWetRippleY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandFoamFleckX, y: sandFoamFleckY, width: 3, height: 1.8)), with: .color(Color(red: 0.92, green: 0.94, blue: 0.95).opacity(0.55)))
                    // Soft driftwood shard on wet sand (map coast cue)
                    let sandDriftwoodShardX = sandFoamFleckX + 4
                    let sandDriftwoodShardY = sandFoamFleckY + 2
                    ctx.fill(Path(CGRect(x: sandDriftwoodShardX, y: sandDriftwoodShardY, width: 5, height: 1.4)), with: .color(Color(red: 0.48, green: 0.38, blue: 0.28).opacity(0.7)))
                    // Soft sand grain glitter speck (map coast cue)
                    let sandGrainGlitterX = sandDriftwoodShardX - 2
                    let sandGrainGlitterY = sandDriftwoodShardY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandGrainGlitterX, y: sandGrainGlitterY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.88, green: 0.84, blue: 0.70).opacity(0.65)))
                    // Soft tide wrack strand (map coast cue)
                    let sandTideWrackX = sandGrainGlitterX + 3
                    let sandTideWrackY = sandGrainGlitterY + 1
                    ctx.fill(Path(CGRect(x: sandTideWrackX, y: sandTideWrackY, width: 6, height: 1.1)), with: .color(Color(red: 0.38, green: 0.42, blue: 0.28).opacity(0.5)))
                    // Soft beach pebble chip (map coast cue)
                    let sandBeachPebbleChipX = sandTideWrackX + 5
                    let sandBeachPebbleChipY = sandTideWrackY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandBeachPebbleChipX, y: sandBeachPebbleChipY, width: 2.5, height: 2)), with: .color(Color(red: 0.58, green: 0.56, blue: 0.52).opacity(0.7)))
                    // Soft sand crab hole rim (map coast cue)
                    let sandCrabHoleRimX = sandBeachPebbleChipX - 3
                    let sandCrabHoleRimY = sandBeachPebbleChipY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: sandCrabHoleRimX, y: sandCrabHoleRimY, width: 3, height: 2)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.28).opacity(0.55)), lineWidth: 0.9)
                    // Soft kelp strand curl (map coast cue)
                    let sandKelpStrandCurlX = sandCrabHoleRimX + 4
                    let sandKelpStrandCurlY = sandCrabHoleRimY - 1
                    ctx.stroke(Path(ellipseIn: CGRect(x: sandKelpStrandCurlX, y: sandKelpStrandCurlY, width: 5, height: 2.5)), with: .color(Color(red: 0.30, green: 0.42, blue: 0.28).opacity(0.55)), lineWidth: 1.0)
                    // Soft sand dollar fragment (map coast cue)
                    let sandDollarFragmentX = sandKelpStrandCurlX + 3
                    let sandDollarFragmentY = sandKelpStrandCurlY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandDollarFragmentX, y: sandDollarFragmentY, width: 3, height: 2.5)), with: .color(Color(red: 0.82, green: 0.78, blue: 0.70).opacity(0.7)))
                    // Soft beach glass shard (map coast cue)
                    let sandBeachGlassShardX = sandDollarFragmentX - 4
                    let sandBeachGlassShardY = sandDollarFragmentY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandBeachGlassShardX, y: sandBeachGlassShardY, width: 2.5, height: 2)), with: .color(Color(red: 0.55, green: 0.72, blue: 0.68).opacity(0.65)))
                    // Soft tide foam bubble (map coast cue)
                    let sandTideFoamBubbleX = sandBeachGlassShardX + 3
                    let sandTideFoamBubbleY = sandBeachGlassShardY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandTideFoamBubbleX, y: sandTideFoamBubbleY, width: 2, height: 2)), with: .color(Color(red: 0.93, green: 0.95, blue: 0.96).opacity(0.55)))
                    // Soft mussel shell half (map coast cue)
                    let sandMusselShellHalfX = sandTideFoamBubbleX + 2
                    let sandMusselShellHalfY = sandTideFoamBubbleY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandMusselShellHalfX, y: sandMusselShellHalfY, width: 3, height: 2)), with: .color(Color(red: 0.35, green: 0.38, blue: 0.48).opacity(0.7)))
                    // Soft crab claw tip (map coast cue)
                    let sandCrabClawTipX = sandMusselShellHalfX - 3
                    let sandCrabClawTipY = sandMusselShellHalfY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandCrabClawTipX, y: sandCrabClawTipY, width: 2.5, height: 1.5)), with: .color(Color(red: 0.72, green: 0.32, blue: 0.22).opacity(0.7)))
                    // Soft starfish arm stub (map coast cue)
                    let sandStarfishArmStubX = sandCrabClawTipX + 4
                    let sandStarfishArmStubY = sandCrabClawTipY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandStarfishArmStubX, y: sandStarfishArmStubY, width: 3, height: 2.5)), with: .color(Color(red: 0.78, green: 0.42, blue: 0.38).opacity(0.65)))
                    // Soft driftwood knot hole (map coast cue)
                    let sandDriftwoodKnotHoleX = sandStarfishArmStubX - 5
                    let sandDriftwoodKnotHoleY = sandStarfishArmStubY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandDriftwoodKnotHoleX, y: sandDriftwoodKnotHoleY, width: 2.2, height: 2)), with: .color(Color(red: 0.30, green: 0.24, blue: 0.16).opacity(0.55)))
                    // Soft pebble wet sheen (map coast cue)
                    let sandPebbleWetSheenX = sandDriftwoodKnotHoleX + 3
                    let sandPebbleWetSheenY = sandDriftwoodKnotHoleY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandPebbleWetSheenX, y: sandPebbleWetSheenY, width: 2.5, height: 1.8)), with: .color(Color(red: 0.55, green: 0.58, blue: 0.60).opacity(0.65)))
                    // Soft tide line wrinkle (map coast cue)
                    let sandTideLineWrinkleX = sandPebbleWetSheenX - 4
                    let sandTideLineWrinkleY = sandPebbleWetSheenY + 2
                    ctx.fill(Path(CGRect(x: sandTideLineWrinkleX, y: sandTideLineWrinkleY, width: 8, height: 0.9)), with: .color(Color(red: 0.72, green: 0.70, blue: 0.65).opacity(0.5)))
                    // Soft seaweed strand (map coast cue)
                    let sandSeaweedStrandX = sandTideLineWrinkleX + 2
                    let sandSeaweedStrandY = sandTideLineWrinkleY - 2
                    ctx.fill(Path(CGRect(x: sandSeaweedStrandX, y: sandSeaweedStrandY, width: 1.2, height: 5)), with: .color(Color(red: 0.25, green: 0.40, blue: 0.28).opacity(0.6)))
                    // Soft foam bubble trail (map coast cue)
                    let sandFoamBubbleTrailX = sandSeaweedStrandX + 3
                    let sandFoamBubbleTrailY = sandSeaweedStrandY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandFoamBubbleTrailX, y: sandFoamBubbleTrailY, width: 2, height: 2)), with: .color(Color(red: 0.93, green: 0.95, blue: 0.96).opacity(0.55)))
                    // Soft shell chip edge (map coast cue)
                    let sandShellChipEdgeX = sandFoamBubbleTrailX - 2
                    let sandShellChipEdgeY = sandFoamBubbleTrailY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandShellChipEdgeX, y: sandShellChipEdgeY, width: 2.8, height: 1.8)), with: .color(Color(red: 0.88, green: 0.84, blue: 0.78).opacity(0.7)))
                    // Soft crab track print (map coast cue)
                    let sandCrabTrackPrintX = sandShellChipEdgeX + 3
                    let sandCrabTrackPrintY = sandShellChipEdgeY
                    ctx.fill(Path(ellipseIn: CGRect(x: sandCrabTrackPrintX, y: sandCrabTrackPrintY, width: 2, height: 1.5)), with: .color(Color(red: 0.42, green: 0.34, blue: 0.26).opacity(0.5)))
                    // Soft kelp frond tip (map coast cue)
                    let sandKelpFrondTipX = sandCrabTrackPrintX - 4
                    let sandKelpFrondTipY = sandCrabTrackPrintY - 2
                    ctx.fill(Path(CGRect(x: sandKelpFrondTipX, y: sandKelpFrondTipY, width: 1.3, height: 4.5)), with: .color(Color(red: 0.28, green: 0.42, blue: 0.30).opacity(0.55)))
                    // Soft tide foam ruffle (map coast cue)
                    let sandTideFoamRuffleX = sandKelpFrondTipX + 3
                    let sandTideFoamRuffleY = sandKelpFrondTipY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: sandTideFoamRuffleX, y: sandTideFoamRuffleY, width: 4, height: 1.5)), with: .color(Color(red: 0.93, green: 0.95, blue: 0.96).opacity(0.5)))
                    // Soft pebble glint chip (map coast cue)
                    let sandPebbleGlintChipX = sandTideFoamRuffleX - 2
                    let sandPebbleGlintChipY = sandTideFoamRuffleY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandPebbleGlintChipX, y: sandPebbleGlintChipY, width: 1.8, height: 1.5)), with: .color(Color(red: 0.78, green: 0.76, blue: 0.72).opacity(0.65)))
                    // Soft shell spiral lip (map coast cue)
                    let sandShellSpiralLipX = sandPebbleGlintChipX + 3
                    let sandShellSpiralLipY = sandPebbleGlintChipY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandShellSpiralLipX, y: sandShellSpiralLipY, width: 2.5, height: 2)), with: .color(Color(red: 0.88, green: 0.78, blue: 0.68).opacity(0.6)))
                    // Soft crab shell fleck (map coast cue)
                    let sandCrabShellFleckX = sandShellSpiralLipX - 2
                    let sandCrabShellFleckY = sandShellSpiralLipY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: sandCrabShellFleckX, y: sandCrabShellFleckY, width: 2, height: 1.6)), with: .color(Color(red: 0.72, green: 0.42, blue: 0.32).opacity(0.55)))
                    // Soft tide pool ripple (map coast cue)
                    let sandTidePoolRippleX = sandCrabShellFleckX + 3
                    let sandTidePoolRippleY = sandCrabShellFleckY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandTidePoolRippleX, y: sandTidePoolRippleY, width: 3.5, height: 1.5)), with: .color(Color(red: 0.45, green: 0.62, blue: 0.70).opacity(0.45)))
                    // Soft driftwood bark chip (map coast cue)
                    let sandDriftwoodBarkChipX = sandTidePoolRippleX - 2
                    let sandDriftwoodBarkChipY = sandTidePoolRippleY + 2
                    ctx.fill(Path(CGRect(x: sandDriftwoodBarkChipX, y: sandDriftwoodBarkChipY, width: 3, height: 1.2)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.6)))
                    // Soft foam bubble dot (map coast cue)
                    let sandFoamBubbleDotX = sandDriftwoodBarkChipX + 3
                    let sandFoamBubbleDotY = sandDriftwoodBarkChipY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandFoamBubbleDotX, y: sandFoamBubbleDotY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.94, green: 0.96, blue: 0.97).opacity(0.55)))
                    // Soft pebble stripe mark (map coast cue)
                    let sandPebbleStripeMarkX = sandFoamBubbleDotX - 2
                    let sandPebbleStripeMarkY = sandFoamBubbleDotY + 2
                    ctx.fill(Path(CGRect(x: sandPebbleStripeMarkX, y: sandPebbleStripeMarkY, width: 2.8, height: 1)), with: .color(Color(red: 0.70, green: 0.68, blue: 0.64).opacity(0.6)))
                    // Soft wave foam lace (map coast cue)
                    let sandWaveFoamLaceX = sandPebbleStripeMarkX + 3
                    let sandWaveFoamLaceY = sandPebbleStripeMarkY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandWaveFoamLaceX, y: sandWaveFoamLaceY, width: 4, height: 1.4)), with: .color(Color(red: 0.92, green: 0.94, blue: 0.95).opacity(0.5)))
                    // Soft shell chip fleck (map coast cue)
                    let sandShellChipFleckX = sandWaveFoamLaceX - 2
                    let sandShellChipFleckY = sandWaveFoamLaceY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: sandShellChipFleckX, y: sandShellChipFleckY, width: 1.8, height: 1.5)), with: .color(Color(red: 0.86, green: 0.78, blue: 0.68).opacity(0.6)))
                    // Soft tide line foam (map coast cue)
                    let sandTideLineFoamX = sandShellChipFleckX + 3
                    let sandTideLineFoamY = sandShellChipFleckY + 1
                    ctx.fill(Path(CGRect(x: sandTideLineFoamX, y: sandTideLineFoamY, width: 4.5, height: 1.1)), with: .color(Color(red: 0.93, green: 0.95, blue: 0.96).opacity(0.5)))
                    // Soft kelp strand tip (map coast cue)
                    let sandKelpStrandTipX = sandTideLineFoamX - 2
                    let sandKelpStrandTipY = sandTideLineFoamY - 2
                    ctx.fill(Path(CGRect(x: sandKelpStrandTipX, y: sandKelpStrandTipY, width: 1.2, height: 4)), with: .color(Color(red: 0.28, green: 0.42, blue: 0.30).opacity(0.55)))
                    // Soft foam crest ripple (map coast cue)
                    let sandFoamCrestRippleX = sandKelpStrandTipX + 3
                    let sandFoamCrestRippleY = sandKelpStrandTipY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: sandFoamCrestRippleX, y: sandFoamCrestRippleY, width: 3.5, height: 1.4)), with: .color(Color(red: 0.92, green: 0.94, blue: 0.95).opacity(0.5)))
                    // Soft drift sand ripple (map coast cue)
                    let sandDriftSandRippleX = sandFoamCrestRippleX - 2
                    let sandDriftSandRippleY = sandFoamCrestRippleY + 2
                    ctx.fill(Path(CGRect(x: sandDriftSandRippleX, y: sandDriftSandRippleY, width: 3.5, height: 1.1)), with: .color(Color(red: 0.82, green: 0.74, blue: 0.58).opacity(0.5)))
                    // Soft sand shell rim shine (map coast cue)
                    let sandShellRimShineX = sandDriftSandRippleX + 2
                    let sandShellRimShineY = sandDriftSandRippleY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: sandShellRimShineX, y: sandShellRimShineY, width: 2.2, height: 1.6)), with: .color(Color(red: 0.90, green: 0.86, blue: 0.78).opacity(0.55)))
                    // Soft pond glint near rock (map water body)
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.01, y: size.height * 0.48, width: size.width * 0.10, height: 14)), with: .color(Color(red: 0.35, green: 0.58, blue: 0.72).opacity(0.4)))
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.03, y: size.height * 0.485, width: size.width * 0.04, height: 5)), with: .color(Color.white.opacity(0.25)))
                    // Soft duck on pond (map wildlife cue)
                    let duckX = size.width * 0.045
                    let duckY = size.height * 0.485
                    ctx.fill(Path(ellipseIn: CGRect(x: duckX, y: duckY, width: 8, height: 5)), with: .color(Color(red: 0.92, green: 0.88, blue: 0.55).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: duckX + 6, y: duckY - 1, width: 4, height: 3.5)), with: .color(Color(red: 0.25, green: 0.25, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: duckX + 9, y: duckY, width: 3, height: 1.5)), with: .color(Color(red: 0.90, green: 0.55, blue: 0.15).opacity(0.9)))
                    // Soft frog on pond edge (map wildlife cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.09, y: size.height * 0.50, width: 6, height: 4)), with: .color(Color(red: 0.30, green: 0.55, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: size.width * 0.093, y: size.height * 0.498, width: 2, height: 2)), with: .color(Color(red: 0.15, green: 0.15, blue: 0.12).opacity(0.7)))
                    // Soft cattail by pond edge (map water cue)
                    let pondCattailX = size.width * 0.015
                    let pondCattailY = size.height * 0.475
                    ctx.fill(Path(CGRect(x: pondCattailX, y: pondCattailY, width: 1.5, height: 14)), with: .color(Color(red: 0.35, green: 0.48, blue: 0.28).opacity(0.8)))
                    ctx.fill(Path(roundedRect: CGRect(x: pondCattailX - 1, y: pondCattailY - 5, width: 3.5, height: 6), cornerRadius: 1), with: .color(Color(red: 0.45, green: 0.32, blue: 0.18).opacity(0.85)))
                    // Soft lily pads on pond (map water cue)
                    for i in 0..<3 {
                        let lilyX = size.width * (0.02 + CGFloat(i) * 0.025)
                        let lilyY = size.height * (0.488 + CGFloat(i % 2) * 0.008)
                        ctx.fill(Path(ellipseIn: CGRect(x: lilyX, y: lilyY, width: 7, height: 4)), with: .color(Color(red: 0.28, green: 0.52, blue: 0.30).opacity(0.7)))
                    }
                    // Soft pond ripples (map water cue)
                    ctx.stroke(Path(ellipseIn: CGRect(x: size.width * 0.04, y: size.height * 0.49, width: 16, height: 6)), with: .color(Color.white.opacity(0.25)), lineWidth: 1)
                    ctx.stroke(Path(ellipseIn: CGRect(x: size.width * 0.05, y: size.height * 0.492, width: 10, height: 4)), with: .color(Color.white.opacity(0.18)), lineWidth: 0.8)
                    // Soft water trough near wash rack
                    ctx.fill(Path(roundedRect: CGRect(x: bx + bw + 6, y: by + bh * 0.75, width: 22, height: 8), cornerRadius: 2), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38)))
                    ctx.fill(Path(roundedRect: CGRect(x: bx + bw + 8, y: by + bh * 0.76, width: 18, height: 5), cornerRadius: 1), with: .color(Color(red: 0.40, green: 0.62, blue: 0.72).opacity(0.65)))
                    // Soft round hay bale by trough (map ranch cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + bw + 30, y: by + bh * 0.72, width: 18, height: 12)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.38).opacity(0.85)))
                    ctx.stroke(Path(ellipseIn: CGRect(x: bx + bw + 30, y: by + bh * 0.72, width: 18, height: 12)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.25).opacity(0.45)), lineWidth: 1)
                    // Soft baling twine remnant on hay bale (map ranch cue)
                    let baleTwineX = bx + bw + 34
                    let baleTwineY = by + bh * 0.74
                    ctx.stroke(Path(ellipseIn: CGRect(x: baleTwineX, y: baleTwineY, width: 10, height: 7)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.55)), lineWidth: 1.2)
                    // Soft milking stool by trough (map ranch cue)
                    let stx = bx + bw + 20
                    let sty = by + bh * 0.85
                    ctx.fill(Path(ellipseIn: CGRect(x: stx, y: sty, width: 10, height: 4)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.85)))
                    for i in 0..<3 {
                        let a = Double(i) / 3.0 * 6.28
                        ctx.fill(Path(CGRect(x: stx + 4 + CGFloat(cos(a)) * 3, y: sty + 3, width: 1.5, height: 5)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.20).opacity(0.8)))
                    }
                    // Soft feed bucket by trough (map ranch cue)
                    let feedBucketX = bx + bw + 38
                    let feedBucketY = by + bh * 0.82
                    ctx.fill(Path(roundedRect: CGRect(x: feedBucketX, y: feedBucketY, width: 10, height: 9), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.40, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: feedBucketX - 1, y: feedBucketY - 2, width: 12, height: 5)), with: .color(Color(red: 0.50, green: 0.36, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: feedBucketX + 2, y: feedBucketY, width: 6, height: 3)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.35).opacity(0.7)))
                    // Soft mud puddle near trough (map ranch cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + bw + 8, y: by + bh + 10, width: 28, height: 8)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.22).opacity(0.55)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + bw + 14, y: by + bh + 11, width: 12, height: 4)), with: .color(Color(red: 0.45, green: 0.55, blue: 0.40).opacity(0.25)))
                    // Soft hoof prints in mud (map ranch cue)
                    for i in 0..<3 {
                        let hoofX = bx + bw + 10 + CGFloat(i) * 7
                        let hoofY = by + bh + 12 + CGFloat(i % 2)
                        ctx.fill(Path(ellipseIn: CGRect(x: hoofX, y: hoofY, width: 4, height: 3)), with: .color(Color(red: 0.32, green: 0.26, blue: 0.18).opacity(0.55)))
                    }
                    // Soft hitching rope loop on trough post (map ranch cue)
                    let troughRopeX = bx + bw + 4
                    let troughRopeY = by + bh * 0.70
                    ctx.stroke(Path(ellipseIn: CGRect(x: troughRopeX, y: troughRopeY, width: 7, height: 6)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.65)), lineWidth: 1.5)
                    // Soft trough water ripple edge (map ranch cue)
                    let troughWaterRippleEdgeX = troughRopeX - 4
                    let troughWaterRippleEdgeY = troughRopeY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: troughWaterRippleEdgeX, y: troughWaterRippleEdgeY, width: 5, height: 1.6)), with: .color(Color(red: 0.55, green: 0.70, blue: 0.78).opacity(0.45)))
                    // Soft spilled oats by feed bucket (map ranch cue)
                    let spilledOatsX = feedBucketX + 8
                    let spilledOatsY = feedBucketY + 8
                    for i in 0..<5 {
                        ctx.fill(Path(ellipseIn: CGRect(x: spilledOatsX + CGFloat(i) * 2.5, y: spilledOatsY + CGFloat(i % 2), width: 2.5, height: 2)), with: .color(Color(red: 0.82, green: 0.72, blue: 0.40).opacity(0.7)))
                    }
                    // Soft morning birds over the pasture
                    for i in 0..<5 {
                        let bxBird = size.width * (0.2 + CGFloat(i) * 0.12)
                        let byBird = size.height * (0.18 + 0.02 * sin(CGFloat(i) * 1.7))
                        var wing = Path()
                        wing.move(to: CGPoint(x: bxBird - 5, y: byBird))
                        wing.addQuadCurve(to: CGPoint(x: bxBird + 5, y: byBird), control: CGPoint(x: bxBird, y: byBird - 5))
                        ctx.stroke(wing, with: .color(Color.black.opacity(0.28)), lineWidth: 1.2)
                    }
                    // Soft crow on the gate crossbeam
                    let crowX = size.width * 0.49
                    let crowY = postY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: crowX, y: crowY, width: 8, height: 5)), with: .color(Color.black.opacity(0.55)))
                    ctx.fill(Path(ellipseIn: CGRect(x: crowX + 6, y: crowY - 1, width: 4, height: 3.5)), with: .color(Color.black.opacity(0.55)))
                    // Soft second crow farther on crossbeam (map wildlife cue)
                    let crow2X = size.width * 0.54
                    let crow2Y = postY - 3
                    ctx.fill(Path(ellipseIn: CGRect(x: crow2X, y: crow2Y, width: 7, height: 4.5)), with: .color(Color.black.opacity(0.45)))
                    ctx.fill(Path(ellipseIn: CGRect(x: crow2X + 5, y: crow2Y - 1, width: 3.5, height: 3)), with: .color(Color.black.opacity(0.45)))
                    // Soft crow droppings speck on crossbeam (map wildlife cue)
                    let crowSpeckX = size.width * 0.515
                    let crowSpeckY = postY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: crowSpeckX, y: crowSpeckY, width: 2, height: 1.5)), with: .color(Color.white.opacity(0.35)))
                    // Soft rooster on fence (map ranch cue)
                    let rox = size.width * 0.28
                    let roy = size.height * 0.565
                    ctx.fill(Path(ellipseIn: CGRect(x: rox, y: roy, width: 9, height: 6)), with: .color(Color(red: 0.85, green: 0.55, blue: 0.25).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rox + 7, y: roy - 1, width: 5, height: 4)), with: .color(Color(red: 0.80, green: 0.50, blue: 0.22).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: rox + 3, y: roy - 4, width: 3, height: 4)), with: .color(Color(red: 0.85, green: 0.20, blue: 0.18).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: rox + 11, y: roy + 1, width: 3, height: 1.5)), with: .color(Color(red: 0.90, green: 0.55, blue: 0.15).opacity(0.9)))
                    // Soft grain scoop lean by rooster fence (map ranch cue)
                    let fenceGrainScoopX = size.width * 0.31
                    let fenceGrainScoopY = size.height * 0.575
                    ctx.fill(Path(CGRect(x: fenceGrainScoopX, y: fenceGrainScoopY, width: 2, height: 8)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: fenceGrainScoopX - 3, y: fenceGrainScoopY + 6, width: 9, height: 5)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.28).opacity(0.85)))
                    // Soft birdhouse on fence post (map homestead cue)
                    let bhx = size.width * 0.38
                    let bhy = size.height * 0.555
                    ctx.fill(Path(CGRect(x: bhx, y: bhy, width: 3, height: 14)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.25).opacity(0.8)))
                    ctx.fill(Path(roundedRect: CGRect(x: bhx - 4, y: bhy - 8, width: 12, height: 10), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.30, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bhx - 1, y: bhy - 5, width: 5, height: 5)), with: .color(Color(red: 0.20, green: 0.16, blue: 0.12).opacity(0.8)))
                    var bhRoof = Path()
                    bhRoof.move(to: CGPoint(x: bhx - 5, y: bhy - 8))
                    bhRoof.addLine(to: CGPoint(x: bhx + 2, y: bhy - 14))
                    bhRoof.addLine(to: CGPoint(x: bhx + 9, y: bhy - 8))
                    bhRoof.closeSubpath()
                    ctx.fill(bhRoof, with: .color(Color(red: 0.35, green: 0.28, blue: 0.22).opacity(0.9)))
                    // Soft chickadee peeking from birdhouse (map wildlife cue)
                    let birdhouseChickadeeX = bhx + 2
                    let birdhouseChickadeeY = bhy - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseChickadeeX, y: birdhouseChickadeeY, width: 4, height: 3)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseChickadeeX + 2.5, y: birdhouseChickadeeY - 0.5, width: 2.5, height: 2.2)), with: .color(Color(red: 0.20, green: 0.18, blue: 0.16).opacity(0.85)))
                    // Soft birdseed scatter under birdhouse (map homestead cue)
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: bhx - 2 + CGFloat(i) * 3, y: bhy + 12, width: 2, height: 1.5)), with: .color(Color(red: 0.75, green: 0.65, blue: 0.40).opacity(0.55)))
                    }
                    // Soft nesting twig lean under birdhouse (map wildlife cue)
                    let birdhouseNestTwigX = bhx - 1
                    let birdhouseNestTwigY = bhy + 10
                    ctx.stroke({
                        var twig = Path()
                        twig.move(to: CGPoint(x: birdhouseNestTwigX, y: birdhouseNestTwigY))
                        twig.addLine(to: CGPoint(x: birdhouseNestTwigX + 9, y: birdhouseNestTwigY + 2))
                        return twig
                    }(), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.7)), lineWidth: 1.2)
                    // Soft birdhouse perch peg under entrance (map wildlife cue)
                    let birdhousePerchPegX = bhx + 1
                    let birdhousePerchPegY = bhy + 2
                    ctx.fill(Path(CGRect(x: birdhousePerchPegX, y: birdhousePerchPegY, width: 8, height: 1.5)), with: .color(Color(red: 0.45, green: 0.34, blue: 0.22).opacity(0.85)))
                    // Soft bird droppings speck under perch (map wildlife cue)
                    let birdhouseDropSpeckX = birdhousePerchPegX + 2
                    let birdhouseDropSpeckY = birdhousePerchPegY + 4
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: birdhouseDropSpeckX + CGFloat(i) * 2.5, y: birdhouseDropSpeckY + CGFloat(i % 2), width: 1.8, height: 1.2)), with: .color(Color(red: 0.88, green: 0.88, blue: 0.82).opacity(0.55)))
                    }
                    // Soft birdhouse roof moss tuft (map wildlife cue)
                    let birdhouseRoofMossX = bhx + 3
                    let birdhouseRoofMossY = bhy - 12
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofMossX, y: birdhouseRoofMossY, width: 5, height: 2.5)), with: .color(Color(red: 0.35, green: 0.52, blue: 0.28).opacity(0.55)))
                    // Soft birdhouse entry hole rim (map wildlife cue)
                    let birdhouseEntryRimX = bhx + 4
                    let birdhouseEntryRimY = bhy - 5
                    ctx.stroke(Path(ellipseIn: CGRect(x: birdhouseEntryRimX, y: birdhouseEntryRimY, width: 4, height: 4)), with: .color(Color(red: 0.30, green: 0.24, blue: 0.18).opacity(0.7)), lineWidth: 1.1)
                    // Soft birdhouse mounting nail heads (map wildlife cue)
                    let birdhouseMountNailX = bhx + 1
                    let birdhouseMountNailY = bhy + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseMountNailX, y: birdhouseMountNailY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseMountNailX + 8, y: birdhouseMountNailY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.8)))
                    // Soft birdhouse perch twig stub (map wildlife cue)
                    let birdhousePerchTwigX = bhx + 3
                    let birdhousePerchTwigY = bhy + 2
                    ctx.fill(Path(CGRect(x: birdhousePerchTwigX, y: birdhousePerchTwigY, width: 6, height: 1.2)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.75)))
                    // Soft birdhouse roof shingle line (map wildlife cue)
                    let birdhouseShingleX = bhx
                    let birdhouseShingleY = bhy - 10
                    ctx.stroke(Path(CGRect(x: birdhouseShingleX, y: birdhouseShingleY, width: 12, height: 1)), with: .color(Color(red: 0.35, green: 0.28, blue: 0.20).opacity(0.55)), lineWidth: 0.9)
                    // Soft birdhouse shadow under box (map wildlife cue)
                    let birdhouseBoxShadowX = bhx + 1
                    let birdhouseBoxShadowY = bhy + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseBoxShadowX, y: birdhouseBoxShadowY, width: 10, height: 2.5)), with: .color(Color(red: 0.18, green: 0.22, blue: 0.14).opacity(0.35)))
                    // Soft birdhouse pole wrap cord (map wildlife cue)
                    let birdhousePoleWrapCordX = bhx + 5
                    let birdhousePoleWrapCordY = bhy + 12
                    ctx.stroke(Path(ellipseIn: CGRect(x: birdhousePoleWrapCordX, y: birdhousePoleWrapCordY, width: 3, height: 2)), with: .color(Color(red: 0.50, green: 0.40, blue: 0.28).opacity(0.65)), lineWidth: 1.0)
                    // Soft birdhouse roof ridge bead (map wildlife cue)
                    let birdhouseRoofRidgeBeadX = bhx + 4
                    let birdhouseRoofRidgeBeadY = bhy - 12
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofRidgeBeadX, y: birdhouseRoofRidgeBeadY, width: 4, height: 1.8)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.24).opacity(0.7)))
                    // Soft birdhouse side vent slit (map wildlife cue)
                    let birdhouseSideVentSlitX = bhx + 10
                    let birdhouseSideVentSlitY = bhy - 2
                    ctx.fill(Path(CGRect(x: birdhouseSideVentSlitX, y: birdhouseSideVentSlitY, width: 1.1, height: 3)), with: .color(Color(red: 0.22, green: 0.18, blue: 0.14).opacity(0.55)))
                    // Soft birdhouse hinge flake (map wildlife cue)
                    let birdhouseHingeFlakeX = bhx + 1
                    let birdhouseHingeFlakeY = bhy + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseHingeFlakeX, y: birdhouseHingeFlakeY, width: 2, height: 2)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.42).opacity(0.7)))
                    // Soft birdhouse nest straw wisp (map wildlife cue)
                    let birdhouseNestStrawWispX = bhx + 3
                    let birdhouseNestStrawWispY = bhy + 4
                    ctx.fill(Path(CGRect(x: birdhouseNestStrawWispX, y: birdhouseNestStrawWispY, width: 4, height: 1.1)), with: .color(Color(red: 0.72, green: 0.62, blue: 0.40).opacity(0.65)))
                    // Soft birdhouse latch pin tip (map wildlife cue)
                    let birdhouseLatchPinTipX = bhx + 9
                    let birdhouseLatchPinTipY = bhy + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseLatchPinTipX, y: birdhouseLatchPinTipY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.40).opacity(0.8)))
                    // Soft birdhouse drip stain streak (map wildlife cue)
                    let birdhouseDripStainStreakX = bhx + 6
                    let birdhouseDripStainStreakY = bhy + 7
                    ctx.fill(Path(CGRect(x: birdhouseDripStainStreakX, y: birdhouseDripStainStreakY, width: 1.1, height: 3.5)), with: .color(Color(red: 0.42, green: 0.36, blue: 0.28).opacity(0.45)))
                    // Soft birdhouse dowel perch tip (map wildlife cue)
                    let birdhouseDowelPerchTipX = bhx + 2
                    let birdhouseDowelPerchTipY = bhy + 9
                    ctx.fill(Path(CGRect(x: birdhouseDowelPerchTipX, y: birdhouseDowelPerchTipY, width: 5, height: 1)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.22).opacity(0.75)))
                    // Soft birdhouse roof moss tuft (map wildlife cue)
                    let birdhouseRoofMossTuftX = bhx + 4
                    let birdhouseRoofMossTuftY = bhy - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofMossTuftX, y: birdhouseRoofMossTuftY, width: 3.5, height: 2)), with: .color(Color(red: 0.32, green: 0.48, blue: 0.28).opacity(0.65)))
                    // Soft birdhouse nail head glint (map wildlife cue)
                    let birdhouseNailHeadGlintX = bhx + 1
                    let birdhouseNailHeadGlintY = bhy + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseNailHeadGlintX, y: birdhouseNailHeadGlintY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.70, green: 0.70, blue: 0.68).opacity(0.8)))
                    // Soft birdhouse roof shingle chip (map wildlife cue)
                    let birdhouseRoofShingleChipX = bhx + 7
                    let birdhouseRoofShingleChipY = bhy
                    ctx.fill(Path(CGRect(x: birdhouseRoofShingleChipX, y: birdhouseRoofShingleChipY, width: 2.5, height: 1.2)), with: .color(Color(red: 0.50, green: 0.28, blue: 0.20).opacity(0.65)))
                    // Soft birdhouse entry hole rim (map wildlife cue)
                    let birdhouseEntryHoleRimX = bhx + 4
                    let birdhouseEntryHoleRimY = bhy + 5
                    ctx.stroke(Path(ellipseIn: CGRect(x: birdhouseEntryHoleRimX, y: birdhouseEntryHoleRimY, width: 3, height: 3)), with: .color(Color(red: 0.25, green: 0.20, blue: 0.15).opacity(0.7)), lineWidth: 0.9)
                    // Soft birdhouse chimney soot (map wildlife cue)
                    let birdhouseChimneySootX = bhx + 8
                    let birdhouseChimneySootY = bhy - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseChimneySootX, y: birdhouseChimneySootY, width: 2, height: 1.5)), with: .color(Color(red: 0.22, green: 0.20, blue: 0.18).opacity(0.6)))
                    // Soft birdhouse wall grain line (map wildlife cue)
                    let birdhouseWallGrainLineX = bhx + 2
                    let birdhouseWallGrainLineY = bhy + 3
                    ctx.fill(Path(CGRect(x: birdhouseWallGrainLineX, y: birdhouseWallGrainLineY, width: 0.8, height: 5)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.45)))
                    // Soft birdhouse roof peak cap (map wildlife cue)
                    let birdhouseRoofPeakCapX = bhx + 5
                    let birdhouseRoofPeakCapY = bhy - 3
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofPeakCapX, y: birdhouseRoofPeakCapY, width: 2.5, height: 1.8)), with: .color(Color(red: 0.52, green: 0.30, blue: 0.22).opacity(0.7)))
                    // Soft birdhouse mount bracket (map wildlife cue)
                    let birdhouseMountBracketX = bhx
                    let birdhouseMountBracketY = bhy + 8
                    ctx.fill(Path(CGRect(x: birdhouseMountBracketX, y: birdhouseMountBracketY, width: 3, height: 1.2)), with: .color(Color(red: 0.42, green: 0.40, blue: 0.36).opacity(0.7)))
                    // Soft birdhouse door hinge pin (map wildlife cue)
                    let birdhouseDoorHingePinX = bhx + 9
                    let birdhouseDoorHingePinY = bhy + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseDoorHingePinX, y: birdhouseDoorHingePinY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.8)))
                    // Soft birdhouse roof moss edge (map wildlife cue)
                    let birdhouseRoofMossEdgeX = bhx + 3
                    let birdhouseRoofMossEdgeY = bhy - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofMossEdgeX, y: birdhouseRoofMossEdgeY, width: 3, height: 1.5)), with: .color(Color(red: 0.30, green: 0.45, blue: 0.26).opacity(0.55)))
                    // Soft birdhouse wire hook curl (map wildlife cue)
                    let birdhouseWireHookCurlX = bhx + 7
                    let birdhouseWireHookCurlY = bhy - 3
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseWireHookCurlX, y: birdhouseWireHookCurlY, width: 2, height: 2)), with: .color(Color(red: 0.48, green: 0.48, blue: 0.50).opacity(0.75)))
                    // Soft birdhouse nest twig end (map wildlife cue)
                    let birdhouseNestTwigEndX = bhx + 4
                    let birdhouseNestTwigEndY = bhy + 8
                    ctx.fill(Path(CGRect(x: birdhouseNestTwigEndX, y: birdhouseNestTwigEndY, width: 3.5, height: 1.1)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.55)))
                    // Soft birdhouse roof shingle gap (map wildlife cue)
                    let birdhouseRoofShingleGapX = bhx + 2
                    let birdhouseRoofShingleGapY = bhy + 1
                    ctx.fill(Path(CGRect(x: birdhouseRoofShingleGapX, y: birdhouseRoofShingleGapY, width: 2.8, height: 1)), with: .color(Color(red: 0.40, green: 0.34, blue: 0.28).opacity(0.6)))
                    // Soft birdhouse perch dowel end (map wildlife cue)
                    let birdhousePerchDowelEndX = bhx + 8
                    let birdhousePerchDowelEndY = bhy + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhousePerchDowelEndX, y: birdhousePerchDowelEndY, width: 2, height: 1.6)), with: .color(Color(red: 0.48, green: 0.38, blue: 0.26).opacity(0.7)))
                    // Soft birdhouse entrance rim wear (map wildlife cue)
                    let birdhouseEntranceRimWearX = bhx + 5
                    let birdhouseEntranceRimWearY = bhy + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseEntranceRimWearX, y: birdhouseEntranceRimWearY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.35, green: 0.30, blue: 0.26).opacity(0.55)))
                    // Soft birdhouse wire twist end (map wildlife cue)
                    let birdhouseWireTwistEndX = bhx + 9
                    let birdhouseWireTwistEndY = bhy - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseWireTwistEndX, y: birdhouseWireTwistEndY, width: 1.7, height: 1.7)), with: .color(Color(red: 0.50, green: 0.50, blue: 0.52).opacity(0.7)))
                    // Soft birdhouse door lint chip (map wildlife cue)
                    let birdhouseDoorLintChipX = bhx + 6
                    let birdhouseDoorLintChipY = bhy + 7
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseDoorLintChipX, y: birdhouseDoorLintChipY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.58).opacity(0.55)))
                    // Soft birdhouse nest fluff bit (map wildlife cue)
                    let birdhouseNestFluffBitX = bhx + 3
                    let birdhouseNestFluffBitY = bhy + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseNestFluffBitX, y: birdhouseNestFluffBitY, width: 2.2, height: 1.6)), with: .color(Color(red: 0.82, green: 0.76, blue: 0.62).opacity(0.55)))
                    // Soft birdhouse roof peak nick (map wildlife cue)
                    let birdhouseRoofPeakNickX = bhx + 5
                    let birdhouseRoofPeakNickY = bhy - 2
                    ctx.fill(Path(CGRect(x: birdhouseRoofPeakNickX, y: birdhouseRoofPeakNickY, width: 2.5, height: 1)), with: .color(Color(red: 0.42, green: 0.36, blue: 0.28).opacity(0.6)))
                    // Soft birdhouse latch hasp (map wildlife cue)
                    let birdhouseLatchHaspsX = bhx + 8
                    let birdhouseLatchHaspsY = bhy + 4
                    ctx.fill(Path(CGRect(x: birdhouseLatchHaspsX, y: birdhouseLatchHaspsY, width: 2, height: 1.2)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.46).opacity(0.75)))
                    // Soft birdhouse perch screw head (map wildlife cue)
                    let birdhousePerchScrewHeadX = bhx + 7
                    let birdhousePerchScrewHeadY = bhy + 11
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhousePerchScrewHeadX, y: birdhousePerchScrewHeadY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.44).opacity(0.75)))
                    // Soft birdhouse roof nail head (map wildlife cue)
                    let birdhouseRoofNailHeadX = bhx + 4
                    let birdhouseRoofNailHeadY = bhy
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseRoofNailHeadX, y: birdhouseRoofNailHeadY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.45, green: 0.43, blue: 0.40).opacity(0.7)))
                    // Soft birdhouse door frame gap (map wildlife cue)
                    let birdhouseDoorFrameGapX = bhx + 6
                    let birdhouseDoorFrameGapY = bhy + 6
                    ctx.fill(Path(CGRect(x: birdhouseDoorFrameGapX, y: birdhouseDoorFrameGapY, width: 1.2, height: 3)), with: .color(Color(red: 0.32, green: 0.28, blue: 0.24).opacity(0.55)))
                    // Soft birdhouse wire coil end (map wildlife cue)
                    let birdhouseWireCoilEndX = bhx + 10
                    let birdhouseWireCoilEndY = bhy + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: birdhouseWireCoilEndX, y: birdhouseWireCoilEndY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.45).opacity(0.7)))
                    // Fence + weeds (weathered yard)
                    for i in 0..<8 {
                        let fencePostX = size.width * 0.08 + CGFloat(i) * size.width * 0.1
                        ctx.fill(Path(CGRect(x: fencePostX, y: size.height * 0.58, width: 4, height: size.height * 0.08)), with: .color(Color(red: 0.52, green: 0.40, blue: 0.28))) // map timber posts
                    }
                    // Soft fence wire rails (map ranch cue)
                    for rail in [0.0, 0.04] {
                        var wire = Path()
                        wire.move(to: CGPoint(x: size.width * 0.08, y: size.height * (0.60 + rail)))
                        wire.addLine(to: CGPoint(x: size.width * 0.78, y: size.height * (0.60 + rail)))
                        ctx.stroke(wire, with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.45)), lineWidth: 1)
                    }
                    // Soft fence post grain whirl (map ranch cue)
                    let fencePostGrainWhirlX = size.width * 0.18
                    let fencePostGrainWhirlY = size.height * 0.595
                    ctx.fill(Path(ellipseIn: CGRect(x: fencePostGrainWhirlX, y: fencePostGrainWhirlY, width: 2.2, height: 2)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.55)))
                    // Soft fence stile steps (map path detail)
                    let stileX = size.width * 0.42
                    let stileY = size.height * 0.575
                    ctx.fill(Path(CGRect(x: stileX, y: stileY, width: 3, height: 18)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: stileX + 10, y: stileY, width: 3, height: 18)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.85)))
                    for step in 0..<3 {
                        ctx.fill(Path(CGRect(x: stileX, y: stileY + 4 + CGFloat(step) * 5, width: 13, height: 2)), with: .color(Color(red: 0.52, green: 0.40, blue: 0.28).opacity(0.8)))
                    }
                    // Soft stile handrail knot (map path detail)
                    let stileRailKnotX = stileX + 4
                    let stileRailKnotY = stileY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRailKnotX, y: stileRailKnotY, width: 5, height: 3.5)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.8)))
                    // Soft stile boot scrape marks (map path detail)
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: stileX + 2 + CGFloat(i) * 3, y: stileY + 15, width: 2.5, height: 1)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.22).opacity(0.45)))
                    }
                    // Soft stile mud clod under bottom step (map path detail)
                    let stileMudClodX = stileX + 3
                    let stileMudClodY = stileY + 17
                    ctx.fill(Path(ellipseIn: CGRect(x: stileMudClodX, y: stileMudClodY, width: 7, height: 3)), with: .color(Color(red: 0.42, green: 0.30, blue: 0.18).opacity(0.5)))
                    // Soft stile boot heel print in mud (map path detail)
                    let stileBootHeelPrintX = stileMudClodX + 8
                    let stileBootHeelPrintY = stileMudClodY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: stileBootHeelPrintX, y: stileBootHeelPrintY, width: 4, height: 2.5)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.16).opacity(0.45)))
                    // Soft stile fence post lichen patch (map path detail)
                    let stilePostLichenX = stileX - 1
                    let stilePostLichenY = stileY + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePostLichenX, y: stilePostLichenY, width: 3.5, height: 2.5)), with: .color(Color(red: 0.45, green: 0.58, blue: 0.32).opacity(0.5)))
                    // Soft stile ant trail on bottom step (map path detail)
                    let stileAntTrailX = stileX + 1
                    let stileAntTrailY = stileY + 14
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: stileAntTrailX + CGFloat(i) * 2.8, y: stileAntTrailY + CGFloat(i % 2), width: 1.5, height: 1.2)), with: .color(Color(red: 0.25, green: 0.18, blue: 0.12).opacity(0.55)))
                    }
                    // Soft stile splinter nick on side rail (map path detail)
                    let stileSplinterNickX = stileX + 11
                    let stileSplinterNickY = stileY + 5
                    ctx.fill(Path(CGRect(x: stileSplinterNickX, y: stileSplinterNickY, width: 1.2, height: 4)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.55)))
                    // Soft stile dew drop on top rail (map path detail)
                    let stileDewDropX = stileX + 5
                    let stileDewDropY = stileY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: stileDewDropX, y: stileDewDropY, width: 2, height: 2)), with: .color(Color(red: 0.70, green: 0.82, blue: 0.90).opacity(0.55)))
                    // Soft stile hinge pin glint (map path detail)
                    let stileHingePinX = stileX + 1
                    let stileHingePinY = stileY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: stileHingePinX, y: stileHingePinY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.8)))
                    // Soft stile grass tuft at base (map path detail)
                    let stileGrassTuftX = stileX + 3
                    let stileGrassTuftY = stileY + 14
                    ctx.fill(Path(CGRect(x: stileGrassTuftX, y: stileGrassTuftY, width: 1, height: 4)), with: .color(Color(red: 0.34, green: 0.50, blue: 0.26).opacity(0.6)))
                    ctx.fill(Path(CGRect(x: stileGrassTuftX + 2, y: stileGrassTuftY + 1, width: 1, height: 3)), with: .color(Color(red: 0.34, green: 0.50, blue: 0.26).opacity(0.55)))
                    // Soft stile mud smear under step (map path detail)
                    let stileMudSmearX = stileX + 6
                    let stileMudSmearY = stileY + 16
                    ctx.fill(Path(ellipseIn: CGRect(x: stileMudSmearX, y: stileMudSmearY, width: 5, height: 2)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.45)))
                    // Soft stile post moss fleck (map path detail)
                    let stilePostMossFleckX = stileX + 0.5
                    let stilePostMossFleckY = stileY + 11
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePostMossFleckX, y: stilePostMossFleckY, width: 2.5, height: 2)), with: .color(Color(red: 0.36, green: 0.48, blue: 0.28).opacity(0.55)))
                    // Soft stile crossbar wear nick (map path detail)
                    let stileCrossbarWearNickX = stileX + 7
                    let stileCrossbarWearNickY = stileY + 6
                    ctx.fill(Path(CGRect(x: stileCrossbarWearNickX, y: stileCrossbarWearNickY, width: 3, height: 1.1)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.26).opacity(0.55)))
                    // Soft stile step scuff mark (map path detail)
                    let stileStepScuffMarkX = stileX + 4
                    let stileStepScuffMarkY = stileY + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: stileStepScuffMarkX, y: stileStepScuffMarkY, width: 4, height: 1.6)), with: .color(Color(red: 0.48, green: 0.40, blue: 0.30).opacity(0.45)))
                    // Soft stile rail lichen patch (map path detail)
                    let stileRailLichenPatchX = stileX + 9
                    let stileRailLichenPatchY = stileY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRailLichenPatchX, y: stileRailLichenPatchY, width: 3, height: 2)), with: .color(Color(red: 0.55, green: 0.62, blue: 0.38).opacity(0.55)))
                    // Soft stile post bark flake (map path detail)
                    let stilePostBarkFlakeX = stileX + 2
                    let stilePostBarkFlakeY = stileY + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePostBarkFlakeX, y: stilePostBarkFlakeY, width: 2.5, height: 3)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.55)))
                    // Soft stile top rail knot scar (map path detail)
                    let stileTopRailKnotScarX = stileX + 6
                    let stileTopRailKnotScarY = stileY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: stileTopRailKnotScarX, y: stileTopRailKnotScarY, width: 2.5, height: 2)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.18).opacity(0.55)))
                    // Soft stile footpad dirt smear (map path detail)
                    let stileFootpadDirtSmearX = stileX + 8
                    let stileFootpadDirtSmearY = stileY + 15
                    ctx.fill(Path(ellipseIn: CGRect(x: stileFootpadDirtSmearX, y: stileFootpadDirtSmearY, width: 4, height: 1.8)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.45)))
                    // Soft stile crossbrace peg (map path detail)
                    let stileCrossbracePegX = stileX + 3
                    let stileCrossbracePegY = stileY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: stileCrossbracePegX, y: stileCrossbracePegY, width: 2, height: 2)), with: .color(Color(red: 0.42, green: 0.34, blue: 0.22).opacity(0.7)))
                    // Soft stile step wear groove (map path detail)
                    let stileStepWearGrooveX = stileX + 5
                    let stileStepWearGrooveY = stileY + 11
                    ctx.fill(Path(CGRect(x: stileStepWearGrooveX, y: stileStepWearGrooveY, width: 6, height: 1)), with: .color(Color(red: 0.36, green: 0.28, blue: 0.18).opacity(0.5)))
                    // Soft stile rung shadow band (map path detail)
                    let stileRungShadowBandX = stileX + 2
                    let stileRungShadowBandY = stileY + 6
                    ctx.fill(Path(CGRect(x: stileRungShadowBandX, y: stileRungShadowBandY, width: 10, height: 1.2)), with: .color(Color(red: 0.28, green: 0.22, blue: 0.14).opacity(0.4)))
                    // Soft stile mud splash speck (map path detail)
                    let stileMudSplashSpeckX = stileX + 9
                    let stileMudSplashSpeckY = stileY + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: stileMudSplashSpeckX, y: stileMudSplashSpeckY, width: 2, height: 1.5)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.18).opacity(0.5)))
                    // Soft stile cap rail warp (map path detail)
                    let stileCapRailWarpX = stileX + 1
                    let stileCapRailWarpY = stileY + 1
                    ctx.fill(Path(CGRect(x: stileCapRailWarpX, y: stileCapRailWarpY, width: 12, height: 1.1)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.18).opacity(0.55)))
                    // Soft stile post base moss (map path detail)
                    let stilePostBaseMossX = stileX
                    let stilePostBaseMossY = stileY + 16
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePostBaseMossX, y: stilePostBaseMossY, width: 4, height: 2)), with: .color(Color(red: 0.28, green: 0.42, blue: 0.24).opacity(0.55)))
                    // Soft stile latch hook tip (map path detail)
                    let stileLatchHookTipX = stileX + 11
                    let stileLatchHookTipY = stileY + 7
                    ctx.fill(Path(ellipseIn: CGRect(x: stileLatchHookTipX, y: stileLatchHookTipY, width: 2, height: 2)), with: .color(Color(red: 0.45, green: 0.43, blue: 0.40).opacity(0.75)))
                    // Soft stile rung bolt head (map path detail)
                    let stileRungBoltHeadX = stileX + 4
                    let stileRungBoltHeadY = stileY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRungBoltHeadX, y: stileRungBoltHeadY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.8)))
                    // Soft stile step corner chip (map path detail)
                    let stileStepCornerChipX = stileX + 10
                    let stileStepCornerChipY = stileY + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: stileStepCornerChipX, y: stileStepCornerChipY, width: 2, height: 1.5)), with: .color(Color(red: 0.36, green: 0.28, blue: 0.18).opacity(0.55)))
                    // Soft stile post top bevel (map path detail)
                    let stilePostTopBevelX = stileX + 1
                    let stilePostTopBevelY = stileY
                    ctx.fill(Path(CGRect(x: stilePostTopBevelX, y: stilePostTopBevelY, width: 3, height: 1)), with: .color(Color(red: 0.44, green: 0.34, blue: 0.22).opacity(0.6)))
                    // Soft stile crossbar wedge (map path detail)
                    let stileCrossbarWedgeX = stileX + 6
                    let stileCrossbarWedgeY = stileY + 4
                    ctx.fill(Path(CGRect(x: stileCrossbarWedgeX, y: stileCrossbarWedgeY, width: 2.5, height: 1.2)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.18).opacity(0.55)))
                    // Soft stile plank knot eye (map path detail)
                    let stilePlankKnotEyeX = stileX + 2
                    let stilePlankKnotEyeY = stileY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePlankKnotEyeX, y: stilePlankKnotEyeY, width: 2.2, height: 1.8)), with: .color(Color(red: 0.36, green: 0.26, blue: 0.16).opacity(0.6)))
                    // Soft stile handrail nick (map path detail)
                    let stileHandrailNickX = stileX + 5
                    let stileHandrailNickY = stileY + 1
                    ctx.fill(Path(CGRect(x: stileHandrailNickX, y: stileHandrailNickY, width: 2.8, height: 1)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.18).opacity(0.55)))
                    // Soft stile post foot ring (map path detail)
                    let stilePostFootRingX = stileX + 1
                    let stilePostFootRingY = stileY + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: stilePostFootRingX, y: stilePostFootRingY, width: 3, height: 1.5)), with: .color(Color(red: 0.34, green: 0.28, blue: 0.20).opacity(0.55)))
                    // Soft stile mud scrape mark (map path detail)
                    let stileMudScrapeMarkX = stileX + 4
                    let stileMudScrapeMarkY = stileY + 12
                    ctx.fill(Path(CGRect(x: stileMudScrapeMarkX, y: stileMudScrapeMarkY, width: 3.2, height: 1.1)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.5)))
                    // Soft stile rung nail head (map path detail)
                    let stileRungNailHeadX = stileX + 6
                    let stileRungNailHeadY = stileY + 7
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRungNailHeadX, y: stileRungNailHeadY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.40).opacity(0.75)))
                    // Soft stile hand groove wear (map path detail)
                    let stileHandGrooveWearX = stileX + 3
                    let stileHandGrooveWearY = stileY + 3
                    ctx.fill(Path(CGRect(x: stileHandGrooveWearX, y: stileHandGrooveWearY, width: 3.5, height: 1)), with: .color(Color(red: 0.36, green: 0.26, blue: 0.16).opacity(0.55)))
                    // Soft stile post grain line (map path detail)
                    let stilePostGrainLineX = stileX + 1
                    let stilePostGrainLineY = stileY + 5
                    ctx.fill(Path(CGRect(x: stilePostGrainLineX, y: stilePostGrainLineY, width: 1, height: 4)), with: .color(Color(red: 0.32, green: 0.24, blue: 0.14).opacity(0.5)))
                    // Soft stile rail bolt washer (map path detail)
                    let stileRailBoltWasherX = stileX + 5
                    let stileRailBoltWasherY = stileY + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRailBoltWasherX, y: stileRailBoltWasherY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.44).opacity(0.75)))
                    // Soft stile step wear scar (map path detail)
                    let stileStepWearScarX = stileX + 3
                    let stileStepWearScarY = stileY + 10
                    ctx.fill(Path(CGRect(x: stileStepWearScarX, y: stileStepWearScarY, width: 3, height: 1.1)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.5)))
                    // Soft stile rung wear nick (map path detail)
                    let stileRungWearNickX = stileX + 6
                    let stileRungWearNickY = stileY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRungWearNickX, y: stileRungWearNickY, width: 1.8, height: 1.5)), with: .color(Color(red: 0.36, green: 0.26, blue: 0.16).opacity(0.55)))
                    // Soft stile plank split line (map path detail)
                    let stilePlankSplitLineX = stileX + 2
                    let stilePlankSplitLineY = stileY + 4
                    ctx.fill(Path(CGRect(x: stilePlankSplitLineX, y: stilePlankSplitLineY, width: 1, height: 5)), with: .color(Color(red: 0.30, green: 0.22, blue: 0.14).opacity(0.5)))
                    // Soft stile handrail wear (map path detail)
                    let stileHandrailWearX = stileX + 4
                    let stileHandrailWearY = stileY + 2
                    ctx.fill(Path(CGRect(x: stileHandrailWearX, y: stileHandrailWearY, width: 3, height: 1)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.18).opacity(0.5)))
                    // Soft stile rung bolt washer (map path detail)
                    let stileRungBoltWasherX = stileX + 5
                    let stileRungBoltWasherY = stileY + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: stileRungBoltWasherX, y: stileRungBoltWasherY, width: 1.7, height: 1.7)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.44).opacity(0.75)))
                    // Soft stile crossbar knot (map path detail)
                    let stileCrossbarKnotX = stileX + 8
                    let stileCrossbarKnotY = stileY + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: stileCrossbarKnotX, y: stileCrossbarKnotY, width: 2, height: 1.8)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.6)))
                    // Soft grape vine on fence (map crop cue)
                    for i in 0..<6 {
                        let vx = size.width * (0.15 + CGFloat(i) * 0.08)
                        ctx.stroke({
                            var vine = Path()
                            vine.move(to: CGPoint(x: vx, y: size.height * 0.58))
                            vine.addQuadCurve(to: CGPoint(x: vx + 12, y: size.height * 0.56), control: CGPoint(x: vx + 6, y: size.height * 0.54))
                            return vine
                        }(), with: .color(Color(red: 0.30, green: 0.48, blue: 0.28).opacity(0.7)), lineWidth: 1.5)
                        ctx.fill(Path(ellipseIn: CGRect(x: vx + 4, y: size.height * 0.555, width: 4, height: 5)), with: .color(Color(red: 0.45, green: 0.22, blue: 0.45).opacity(0.7)))
                    }
                    for i in 0..<12 {
                        let wx = size.width * (0.1 + CGFloat(i) * 0.07)
                        ctx.fill(Path(ellipseIn: CGRect(x: wx, y: size.height * 0.62, width: 10, height: 16)), with: .color(Color(red: 0.40, green: 0.48, blue: 0.26).opacity(0.85)))
                    }
                    // Soft wildflower strip along fence (map meadow color)
                    for i in 0..<10 {
                        let fx = size.width * (0.12 + CGFloat(i) * 0.075)
                        let hue = Double(i % 4)
                        ctx.fill(Path(ellipseIn: CGRect(x: fx, y: size.height * 0.605, width: 5, height: 4)), with: .color(Color(red: 0.75 + hue * 0.05, green: 0.35 + hue * 0.08, blue: 0.45).opacity(0.55)))
                    }
                    // Soft butterflies over meadow (map wildlife cue)
                    for i in 0..<3 {
                        let bfx = size.width * (0.25 + CGFloat(i) * 0.15)
                        let bfy = size.height * (0.58 - CGFloat(i % 2) * 0.02)
                        ctx.fill(Path(ellipseIn: CGRect(x: bfx, y: bfy, width: 5, height: 3)), with: .color(Color(red: 0.95, green: 0.70, blue: 0.25).opacity(0.75)))
                        ctx.fill(Path(ellipseIn: CGRect(x: bfx + 3, y: bfy, width: 5, height: 3)), with: .color(Color(red: 0.95, green: 0.55, blue: 0.20).opacity(0.7)))
                    }
                    // Soft dragonfly over weeds (map wildlife cue)
                    let dragonflyX = size.width * 0.55
                    let dragonflyY = size.height * 0.595
                    ctx.fill(Path(CGRect(x: dragonflyX, y: dragonflyY, width: 6, height: 1.5)), with: .color(Color(red: 0.25, green: 0.35, blue: 0.40).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dragonflyX - 2, y: dragonflyY - 2, width: 5, height: 3)), with: .color(Color(red: 0.55, green: 0.75, blue: 0.70).opacity(0.55)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dragonflyX + 3, y: dragonflyY - 2, width: 5, height: 3)), with: .color(Color(red: 0.55, green: 0.75, blue: 0.70).opacity(0.55)))
                    // Soft cricket in fence weeds (map wildlife cue)
                    let fenceCricketX = size.width * 0.48
                    let fenceCricketY = size.height * 0.618
                    ctx.fill(Path(ellipseIn: CGRect(x: fenceCricketX, y: fenceCricketY, width: 4, height: 2.5)), with: .color(Color(red: 0.35, green: 0.42, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: fenceCricketX - 2, y: fenceCricketY + 1, width: 2, height: 0.8)), with: .color(Color(red: 0.30, green: 0.35, blue: 0.18).opacity(0.7)))
                    // Soft corn stalks strip (map crop cue)
                    for i in 0..<6 {
                        let cx = size.width * (0.78 + CGFloat(i) * 0.025)
                        let cy = size.height * 0.52
                        ctx.fill(Path(CGRect(x: cx, y: cy, width: 2, height: 16)), with: .color(Color(red: 0.40, green: 0.55, blue: 0.28).opacity(0.8)))
                        ctx.fill(Path(ellipseIn: CGRect(x: cx - 2, y: cy - 2, width: 6, height: 5)), with: .color(Color(red: 0.85, green: 0.75, blue: 0.35).opacity(0.7)))
                    }
                    // Soft sunflowers by corn (map crop cue)
                    for i in 0..<3 {
                        let sx = size.width * (0.76 + CGFloat(i) * 0.03)
                        let sy = size.height * 0.48
                        ctx.fill(Path(CGRect(x: sx + 2, y: sy, width: 2, height: 14)), with: .color(Color(red: 0.35, green: 0.50, blue: 0.25).opacity(0.8)))
                        ctx.fill(Path(ellipseIn: CGRect(x: sx - 2, y: sy - 6, width: 10, height: 10)), with: .color(Color(red: 0.92, green: 0.75, blue: 0.20).opacity(0.85)))
                        ctx.fill(Path(ellipseIn: CGRect(x: sx + 1, y: sy - 3, width: 4, height: 4)), with: .color(Color(red: 0.35, green: 0.22, blue: 0.12).opacity(0.85)))
                    }
                    // Soft scarecrow stake by corn strip (map crop cue)
                    let cornScarecrowX = size.width * 0.86
                    let cornScarecrowY = size.height * 0.50
                    ctx.fill(Path(CGRect(x: cornScarecrowX, y: cornScarecrowY, width: 2, height: 18)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: cornScarecrowX - 6, y: cornScarecrowY + 4, width: 14, height: 3)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cornScarecrowX - 3, y: cornScarecrowY - 4, width: 8, height: 7)), with: .color(Color(red: 0.85, green: 0.72, blue: 0.45).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cornScarecrowX - 4, y: cornScarecrowY - 5, width: 10, height: 3)), with: .color(Color(red: 0.35, green: 0.40, blue: 0.55).opacity(0.8)))
                    // Lush tree cluster (map-bar forest density) + orchard fruit
                    for i in 0..<5 {
                        let ox = size.width * (0.06 + CGFloat(i) * 0.07)
                        let oy = size.height * (0.46 + CGFloat(i % 2) * 0.02)
                        ctx.fill(Path(CGRect(x: ox + 7, y: oy, width: 4, height: 20)), with: .color(Color(red: 0.36, green: 0.26, blue: 0.16)))
                        ctx.fill(Path(ellipseIn: CGRect(x: ox - 2, y: oy - 18, width: 22, height: 20)), with: .color(Color(red: 0.26, green: 0.55, blue: 0.24).opacity(0.95)))
                        ctx.fill(Path(ellipseIn: CGRect(x: ox + 4, y: oy - 22, width: 14, height: 12)), with: .color(Color(red: 0.32, green: 0.60, blue: 0.28).opacity(0.9)))
                        if i < 4 {
                            ctx.fill(Path(ellipseIn: CGRect(x: ox + 6, y: oy - 6, width: 4, height: 4)), with: .color(Color(red: 0.78, green: 0.22, blue: 0.22).opacity(0.85)))
                        }
                    }
                    // Soft beehive under orchard (map homestead cue)
                    let hiveX = size.width * 0.20
                    let hiveY = size.height * 0.545
                    ctx.fill(Path(roundedRect: CGRect(x: hiveX, y: hiveY, width: 12, height: 14), cornerRadius: 2), with: .color(Color(red: 0.72, green: 0.55, blue: 0.28).opacity(0.85)))
                    for i in 0..<3 {
                        ctx.stroke(Path(CGRect(x: hiveX + 1, y: hiveY + 3 + CGFloat(i) * 3, width: 10, height: 0.5)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.15).opacity(0.5)), lineWidth: 0.8)
                    }
                    // Soft smoker can by beehive (map homestead cue)
                    let hiveSmokerX = hiveX - 10
                    let hiveSmokerY = hiveY + 4
                    ctx.fill(Path(roundedRect: CGRect(x: hiveSmokerX, y: hiveSmokerY, width: 7, height: 9), cornerRadius: 1), with: .color(Color(red: 0.40, green: 0.42, blue: 0.44).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: hiveSmokerX + 2, y: hiveSmokerY - 4, width: 3, height: 5)), with: .color(Color(red: 0.35, green: 0.36, blue: 0.38).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hiveSmokerX + 1, y: hiveSmokerY - 6, width: 5, height: 3)), with: .color(Color.white.opacity(0.25)))
                    // Soft fallen apples under orchard (map harvest cue)
                    for i in 0..<4 {
                        let fallenAppleX = size.width * (0.08 + CGFloat(i) * 0.035)
                        let fallenAppleY = size.height * (0.575 + CGFloat(i % 2) * 0.008)
                        ctx.fill(Path(ellipseIn: CGRect(x: fallenAppleX, y: fallenAppleY, width: 4, height: 3.5)), with: .color(Color(red: 0.78, green: 0.22, blue: 0.20).opacity(0.7)))
                    }
                    // Soft apple crate under orchard (map harvest cue)
                    let appleCrateX = size.width * 0.12
                    let appleCrateY = size.height * 0.555
                    ctx.fill(Path(roundedRect: CGRect(x: appleCrateX, y: appleCrateY, width: 14, height: 9), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.85)))
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: appleCrateX + 2 + CGFloat(i) * 3.5, y: appleCrateY + 1, width: 4, height: 4)), with: .color(Color(red: 0.80, green: 0.22, blue: 0.20).opacity(0.85)))
                    }
                    // Soft orchard apple stem scar (map harvest cue)
                    let orchardAppleStemScarX = appleCrateX + 5
                    let orchardAppleStemScarY = appleCrateY - 2
                    ctx.fill(Path(CGRect(x: orchardAppleStemScarX, y: orchardAppleStemScarY, width: 1.2, height: 2.2)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.20).opacity(0.6)))
                    // Soft bees near hive (map wildlife cue)
                    for i in 0..<3 {
                        let bxBee = hiveX + 14 + CGFloat(i) * 5
                        let byBee = hiveY + CGFloat(i % 2) * 4
                        ctx.fill(Path(ellipseIn: CGRect(x: bxBee, y: byBee, width: 3, height: 2)), with: .color(Color(red: 0.95, green: 0.80, blue: 0.20).opacity(0.85)))
                    }
                    // Garden plots + low stone wall (map homestead)
                    ctx.fill(Path(CGRect(x: size.width * 0.51, y: size.height * 0.575, width: size.width * 0.10, height: size.height * 0.05)), with: .color(Color(red: 0.50, green: 0.46, blue: 0.40).opacity(0.75)))
                    ctx.fill(Path(CGRect(x: size.width * 0.52, y: size.height * 0.58, width: size.width * 0.08, height: size.height * 0.04)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.28).opacity(0.7)))
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: size.width * 0.53 + CGFloat(i) * 8, y: size.height * 0.585, width: 6, height: 8)), with: .color(Color(red: 0.32, green: 0.55, blue: 0.28)))
                    }
                    // Soft scarecrow in garden (map homestead cue)
                    let scx = size.width * 0.585
                    let scy = size.height * 0.555
                    ctx.fill(Path(CGRect(x: scx, y: scy, width: 2.5, height: 18)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.22)))
                    ctx.fill(Path(CGRect(x: scx - 8, y: scy + 4, width: 18, height: 2.5)), with: .color(Color(red: 0.55, green: 0.28, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: scx - 3, y: scy - 6, width: 8, height: 7)), with: .color(Color(red: 0.72, green: 0.58, blue: 0.35).opacity(0.9)))
                    // Soft scarecrow hat brim (map homestead cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: scx - 6, y: scy - 7, width: 14, height: 4)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.18).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: scx - 2, y: scy - 11, width: 7, height: 5)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.18).opacity(0.9)))
                    // Soft crow on scarecrow arm (map wildlife cue)
                    let scareCrowX = scx + 6
                    let scareCrowY = scy + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: scareCrowX, y: scareCrowY, width: 6, height: 4)), with: .color(Color.black.opacity(0.55)))
                    ctx.fill(Path(ellipseIn: CGRect(x: scareCrowX + 4, y: scareCrowY - 1, width: 3.5, height: 3)), with: .color(Color.black.opacity(0.55)))
                    // Soft stone bench by garden (map homestead cue)
                    let sbx = size.width * 0.505
                    let sby = size.height * 0.548
                    ctx.fill(Path(roundedRect: CGRect(x: sbx, y: sby, width: 20, height: 5), cornerRadius: 1), with: .color(Color(red: 0.58, green: 0.55, blue: 0.50).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: sbx + 2, y: sby + 5, width: 3, height: 5)), with: .color(Color(red: 0.52, green: 0.50, blue: 0.46).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: sbx + 15, y: sby + 5, width: 3, height: 5)), with: .color(Color(red: 0.52, green: 0.50, blue: 0.46).opacity(0.8)))
                    // Soft pumpkins by garden wall (map harvest cue)
                    for i in 0..<3 {
                        let px = size.width * 0.51 + CGFloat(i) * 10
                        ctx.fill(Path(ellipseIn: CGRect(x: px, y: size.height * 0.565, width: 9, height: 7)), with: .color(Color(red: 0.90, green: 0.48, blue: 0.18).opacity(0.85)))
                        ctx.fill(Path(CGRect(x: px + 3.5, y: size.height * 0.562, width: 2, height: 3)), with: .color(Color(red: 0.35, green: 0.45, blue: 0.22).opacity(0.7)))
                    }
                    // Soft gourd beside pumpkins (map harvest cue)
                    let gourdX = size.width * 0.545
                    let gourdY = size.height * 0.568
                    ctx.fill(Path(ellipseIn: CGRect(x: gourdX, y: gourdY, width: 7, height: 5)), with: .color(Color(red: 0.55, green: 0.70, blue: 0.30).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: gourdX + 2.5, y: gourdY - 2, width: 1.5, height: 3)), with: .color(Color(red: 0.35, green: 0.45, blue: 0.22).opacity(0.7)))
                    // Soft watering can by garden (map homestead cue)
                    let wcx = size.width * 0.50
                    let wcy = size.height * 0.552
                    ctx.fill(Path(ellipseIn: CGRect(x: wcx, y: wcy, width: 10, height: 7)), with: .color(Color(red: 0.45, green: 0.55, blue: 0.40).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: wcx + 8, y: wcy + 1, width: 8, height: 2)), with: .color(Color(red: 0.40, green: 0.50, blue: 0.35).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: wcx + 2, y: wcy - 3, width: 2.5, height: 4)), with: .color(Color(red: 0.40, green: 0.50, blue: 0.35).opacity(0.8)))
                    // Soft garden trowel by watering can (map homestead cue)
                    let gardenTrowelX = wcx - 8
                    let gardenTrowelY = wcy + 2
                    ctx.fill(Path(CGRect(x: gardenTrowelX, y: gardenTrowelY, width: 2, height: 8)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: gardenTrowelX - 2, y: gardenTrowelY + 7, width: 6, height: 4)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.85)))
                    // Soft pump handle wear gloss (map homestead cue)
                    let pumpHandleWearGlossX = wcx + 4
                    let pumpHandleWearGlossY = wcy - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: pumpHandleWearGlossX, y: pumpHandleWearGlossY, width: 2.4, height: 1.5)), with: .color(Color(red: 0.70, green: 0.75, blue: 0.65).opacity(0.55)))
                    // Soft herb pots by garden (map homestead cue)
                    for i in 0..<3 {
                        let herbPotX = size.width * 0.545 + CGFloat(i) * 8
                        ctx.fill(Path(roundedRect: CGRect(x: herbPotX, y: size.height * 0.56, width: 7, height: 6), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.35, blue: 0.25).opacity(0.8)))
                        ctx.fill(Path(ellipseIn: CGRect(x: herbPotX + 1, y: size.height * 0.552, width: 5, height: 5)), with: .color(Color(red: 0.30, green: 0.52, blue: 0.28).opacity(0.85)))
                    }
                    // Soft tomato stakes in garden (map homestead cue)
                    for i in 0..<4 {
                        let stakeX = size.width * 0.52 + CGFloat(i) * 6
                        ctx.fill(Path(CGRect(x: stakeX, y: size.height * 0.545, width: 1.5, height: 12)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.22).opacity(0.75)))
                        ctx.fill(Path(ellipseIn: CGRect(x: stakeX - 1, y: size.height * 0.55, width: 4, height: 4)), with: .color(Color(red: 0.85, green: 0.25, blue: 0.18).opacity(0.7)))
                    }
                    let wellX = size.width * 0.48
                    let wellY = size.height * 0.54
                    ctx.fill(Path(ellipseIn: CGRect(x: wellX, y: wellY, width: 16, height: 10)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48)))
                    ctx.fill(Path(ellipseIn: CGRect(x: wellX + 3, y: wellY + 2, width: 10, height: 6)), with: .color(Color(red: 0.35, green: 0.48, blue: 0.62).opacity(0.75)))
                    // Soft cobbles around well (map path detail)
                    for i in 0..<5 {
                        let cx = wellX - 6 + CGFloat(i) * 6
                        ctx.fill(Path(ellipseIn: CGRect(x: cx, y: wellY + 9, width: 5, height: 3.5)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    }
                    // Soft well crank
                    ctx.fill(Path(CGRect(x: wellX + 6, y: wellY - 8, width: 2, height: 8)), with: .color(Color(red: 0.40, green: 0.35, blue: 0.30).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: wellX + 2, y: wellY - 8, width: 10, height: 2)), with: .color(Color(red: 0.40, green: 0.35, blue: 0.30).opacity(0.8)))
                    // Soft hanging well bucket (map homestead cue)
                    let wellPailHangX = wellX + 12
                    let wellPailHangY = wellY - 2
                    ctx.stroke({
                        var wellRope = Path()
                        wellRope.move(to: CGPoint(x: wellX + 10, y: wellY - 8))
                        wellRope.addLine(to: CGPoint(x: wellPailHangX + 3, y: wellPailHangY))
                        return wellRope
                    }(), with: .color(Color(red: 0.45, green: 0.40, blue: 0.32).opacity(0.65)), lineWidth: 1)
                    ctx.fill(Path(roundedRect: CGRect(x: wellPailHangX, y: wellPailHangY, width: 7, height: 6), cornerRadius: 1), with: .color(Color(red: 0.42, green: 0.38, blue: 0.34).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: wellPailHangX + 1, y: wellPailHangY + 1, width: 5, height: 2)), with: .color(Color(red: 0.40, green: 0.58, blue: 0.70).opacity(0.45)))
                    // Soft well bucket on rope (map homestead cue)
                    let wellBucketX = wellX + 5
                    let wellBucketY = wellY - 2
                    ctx.fill(Path(CGRect(x: wellBucketX + 3, y: wellY - 8, width: 1, height: 6)), with: .color(Color(red: 0.35, green: 0.32, blue: 0.28).opacity(0.7)))
                    ctx.fill(Path(roundedRect: CGRect(x: wellBucketX, y: wellBucketY, width: 7, height: 6), cornerRadius: 1), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.85)))
                    // Soft well rope fiber fuzz (map homestead cue)
                    let wellRopeFiberFuzzX = wellBucketX + 6
                    let wellRopeFiberFuzzY = wellY - 6
                    ctx.fill(Path(CGRect(x: wellRopeFiberFuzzX, y: wellRopeFiberFuzzY, width: 1.4, height: 2.5)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.38).opacity(0.5)))
                    // Wash-rack posts by the barn.
                    for i in 0..<3 {
                        let washPostX = bx + bw + 8 + CGFloat(i) * 10
                        ctx.fill(Path(CGRect(x: washPostX, y: by + bh * 0.55, width: 3, height: bh * 0.4)), with: .color(Color(red: 0.70, green: 0.68, blue: 0.62)))
                    }
                    // Soft wash bucket under rack (map ranch cue)
                    let washBucketX = bx + bw + 12
                    let washBucketY = by + bh * 0.88
                    ctx.fill(Path(roundedRect: CGRect(x: washBucketX, y: washBucketY, width: 12, height: 8), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.58, blue: 0.60).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: washBucketX + 2, y: washBucketY + 1, width: 8, height: 4)), with: .color(Color(red: 0.40, green: 0.62, blue: 0.72).opacity(0.5)))
                    // Soft scrub brush by wash rack (map ranch cue)
                    let scrubBrushX = washBucketX + 14
                    let scrubBrushY = washBucketY - 2
                    ctx.fill(Path(CGRect(x: scrubBrushX, y: scrubBrushY, width: 2, height: 10)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(roundedRect: CGRect(x: scrubBrushX - 2, y: scrubBrushY + 8, width: 7, height: 4), cornerRadius: 1), with: .color(Color(red: 0.70, green: 0.55, blue: 0.35).opacity(0.85)))
                    // Soft sponge on wash rack rail (map ranch cue)
                    let washSpongeX = washBucketX + 4
                    let washSpongeY = by + bh * 0.58
                    ctx.fill(Path(roundedRect: CGRect(x: washSpongeX, y: washSpongeY, width: 8, height: 5), cornerRadius: 1), with: .color(Color(red: 0.95, green: 0.75, blue: 0.35).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: washSpongeX + 1, y: washSpongeY + 1, width: 6, height: 1)), with: .color(Color(red: 0.85, green: 0.60, blue: 0.25).opacity(0.5)))
                    // Soft tool rack on barn wall (map ranch cue)
                    ctx.fill(Path(CGRect(x: bx + 6, y: by + bh * 0.35, width: 18, height: 3)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.22).opacity(0.8)))
                    for i in 0..<3 {
                        let toolRackX = bx + 8 + CGFloat(i) * 5
                        ctx.fill(Path(CGRect(x: toolRackX, y: by + bh * 0.38, width: 2, height: 12)), with: .color(Color(red: 0.45, green: 0.45, blue: 0.48).opacity(0.75)))
                        ctx.fill(Path(ellipseIn: CGRect(x: toolRackX - 2, y: by + bh * 0.48, width: 6, height: 4)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.22).opacity(0.7)))
                    }
                    // Soft pitchfork leaning on barn (map ranch cue)
                    let forkX = bx + bw * 0.32
                    let forkY = by + bh * 0.45
                    ctx.fill(Path(CGRect(x: forkX, y: forkY, width: 2, height: bh * 0.5)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.85)))
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: forkX - 3 + CGFloat(i) * 3, y: forkY - 2, width: 1.5, height: 10)), with: .color(Color(red: 0.50, green: 0.50, blue: 0.52).opacity(0.85)))
                    }
                    // Hay bales stacked by the barn door.
                    for i in 0..<2 {
                        let hbX = bx + 10 + CGFloat(i) * 18
                        let hbY = by + bh - 14
                        ctx.fill(Path(roundedRect: CGRect(x: hbX, y: hbY, width: 16, height: 10), cornerRadius: 2), with: .color(Color(red: 0.82, green: 0.68, blue: 0.28)))
                        ctx.stroke(Path(roundedRect: CGRect(x: hbX, y: hbY, width: 16, height: 10), cornerRadius: 2), with: .color(Color(red: 0.62, green: 0.50, blue: 0.18).opacity(0.6)), lineWidth: 1)
                    }
                    ctx.fill(Path(roundedRect: CGRect(x: bx + 18, y: by + bh - 22, width: 16, height: 10), cornerRadius: 2), with: .color(Color(red: 0.78, green: 0.64, blue: 0.26)))
                    // Soft silo (map homestead cue)
                    let siloX = bx + bw + 14
                    let siloY = by + bh * 0.15
                    ctx.fill(Path(roundedRect: CGRect(x: siloX, y: siloY, width: 16, height: bh * 0.7), cornerRadius: 3), with: .color(Color(red: 0.62, green: 0.58, blue: 0.52)))
                    ctx.fill(Path(ellipseIn: CGRect(x: siloX - 1, y: siloY - 6, width: 18, height: 10)), with: .color(Color(red: 0.55, green: 0.28, blue: 0.22)))
                    ctx.fill(Path(CGRect(x: siloX, y: siloY, width: 3, height: bh * 0.7)), with: .color(Color(red: 1.0, green: 0.92, blue: 0.7).opacity(0.2)))
                    // Soft silo chute pipe (map ranch cue)
                    let siloChuteX = siloX + 14
                    let siloChuteY = siloY + bh * 0.35
                    ctx.fill(Path(roundedRect: CGRect(x: siloChuteX, y: siloChuteY, width: 10, height: 3), cornerRadius: 1), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: siloChuteX + 8, y: siloChuteY + 2, width: 2.5, height: 12)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.75)))
                    // Soft wind sock on silo (map rural cue)
                    ctx.fill(Path(CGRect(x: siloX + 7, y: siloY - 14, width: 1.5, height: 10)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.8)))
                    var sock = Path()
                    sock.move(to: CGPoint(x: siloX + 8, y: siloY - 12))
                    sock.addLine(to: CGPoint(x: siloX + 22, y: siloY - 10))
                    sock.addLine(to: CGPoint(x: siloX + 22, y: siloY - 6))
                    sock.addLine(to: CGPoint(x: siloX + 8, y: siloY - 8))
                    sock.closeSubpath()
                    ctx.fill(sock, with: .color(Color(red: 0.85, green: 0.55, blue: 0.20).opacity(0.8)))
                    // Soft silo access ladder (map ranch cue)
                    let siloLadderX = siloX - 5
                    ctx.fill(Path(CGRect(x: siloLadderX, y: siloY + 4, width: 1.5, height: bh * 0.55)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.75)))
                    ctx.fill(Path(CGRect(x: siloLadderX + 5, y: siloY + 4, width: 1.5, height: bh * 0.55)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.75)))
                    for rung in 0..<6 {
                        ctx.fill(Path(CGRect(x: siloLadderX, y: siloY + 6 + CGFloat(rung) * 8, width: 6.5, height: 1.2)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    }
                    // Soft grain sacks by silo (map ranch cue)
                    for i in 0..<2 {
                        let gx = siloX + 18 + CGFloat(i) * 10
                        let gy = by + bh * 0.78
                        ctx.fill(Path(ellipseIn: CGRect(x: gx, y: gy, width: 12, height: 10)), with: .color(Color(red: 0.72, green: 0.62, blue: 0.40).opacity(0.85)))
                        ctx.fill(Path(CGRect(x: gx + 2, y: gy + 2, width: 8, height: 3)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.28).opacity(0.5)))
                    }
                    // Soft spilled grain near sacks (map ranch cue)
                    for i in 0..<5 {
                        ctx.fill(Path(ellipseIn: CGRect(x: siloX + 20 + CGFloat(i) * 3, y: by + bh * 0.90 + CGFloat(i % 2), width: 2.5, height: 2)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.35).opacity(0.7)))
                    }
                    // Soft grain cart dolly by sacks (map ranch cue)
                    let grainDollyX = siloX + 36
                    let grainDollyY = by + bh * 0.82
                    ctx.fill(Path(roundedRect: CGRect(x: grainDollyX, y: grainDollyY, width: 14, height: 6), cornerRadius: 1), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: grainDollyX + 1, y: grainDollyY + 4, width: 5, height: 5)), with: .color(Color(red: 0.28, green: 0.26, blue: 0.24).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: grainDollyX + 8, y: grainDollyY + 4, width: 5, height: 5)), with: .color(Color(red: 0.28, green: 0.26, blue: 0.24).opacity(0.8)))
                    // Soft chickens pecking near the barn.
                    for i in 0..<3 {
                        let cxHen = bx + bw * 0.55 + CGFloat(i) * 14
                        let cyHen = by + bh + 4
                        ctx.fill(Path(ellipseIn: CGRect(x: cxHen, y: cyHen, width: 8, height: 6)), with: .color(Color(red: 0.92, green: 0.88, blue: 0.78)))
                        ctx.fill(Path(ellipseIn: CGRect(x: cxHen + 6, y: cyHen + 1, width: 4, height: 3.5)), with: .color(Color(red: 0.90, green: 0.85, blue: 0.72)))
                        ctx.fill(Path(CGRect(x: cxHen + 9, y: cyHen + 2, width: 3, height: 1.5)), with: .color(Color(red: 0.90, green: 0.55, blue: 0.18)))
                    }
                    // Soft nesting box by barn (map ranch cue)
                    ctx.fill(Path(roundedRect: CGRect(x: bx + bw * 0.08, y: by + bh * 0.55, width: 14, height: 12), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.40, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + bw * 0.08 + 3, y: by + bh * 0.58, width: 8, height: 6)), with: .color(Color(red: 0.25, green: 0.20, blue: 0.16).opacity(0.7)))
                    // Soft nest straw tuft on nesting box (map ranch cue)
                    let nestStrawTuftX = bx + bw * 0.08 + 2
                    let nestStrawTuftY = by + bh * 0.53
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: nestStrawTuftX + CGFloat(i) * 3, y: nestStrawTuftY + CGFloat(i % 2), width: 2.5, height: 1.5)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.38).opacity(0.65)))
                    }
                    // Soft eggs in nesting box (map ranch cue)
                    for i in 0..<2 {
                        ctx.fill(Path(ellipseIn: CGRect(x: bx + bw * 0.08 + 4 + CGFloat(i) * 4, y: by + bh * 0.59, width: 3.5, height: 4.5)), with: .color(Color(red: 0.92, green: 0.88, blue: 0.75).opacity(0.85)))
                    }
                    // Soft chicken wire coop panel (map ranch cue)
                    let coopWireX = bx + bw * 0.55
                    let coopWireY = by + bh * 0.70
                    ctx.stroke(Path(roundedRect: CGRect(x: coopWireX, y: coopWireY, width: 22, height: 16), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.55)), lineWidth: 1)
                    for i in 0..<4 {
                        ctx.stroke({
                            var mesh = Path()
                            mesh.move(to: CGPoint(x: coopWireX + CGFloat(i) * 5.5, y: coopWireY))
                            mesh.addLine(to: CGPoint(x: coopWireX + CGFloat(i) * 5.5, y: coopWireY + 16))
                            return mesh
                        }(), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.35)), lineWidth: 0.8)
                    }
                    // Soft coop nest straw tip (map ranch cue)
                    let coopNestStrawTipX = coopWireX + 3
                    let coopNestStrawTipY = coopWireY + 2
                    ctx.fill(Path(CGRect(x: coopNestStrawTipX, y: coopNestStrawTipY, width: 3.2, height: 1.2)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.38).opacity(0.6)))
                    // Soft milk can by barn wall (map ranch cue)
                    let milkCanX = bx + bw * 0.02
                    let milkCanY = by + bh * 0.72
                    ctx.fill(Path(roundedRect: CGRect(x: milkCanX, y: milkCanY, width: 9, height: 14), cornerRadius: 2), with: .color(Color(red: 0.72, green: 0.74, blue: 0.76).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: milkCanX - 1, y: milkCanY - 2, width: 11, height: 5)), with: .color(Color(red: 0.65, green: 0.67, blue: 0.70).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: milkCanX + 3, y: milkCanY - 5, width: 3, height: 4)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.58).opacity(0.8)))
                    // Soft milk stool beside can (map ranch cue)
                    let milkStoolX = milkCanX + 11
                    let milkStoolY = milkCanY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: milkStoolX, y: milkStoolY, width: 8, height: 3.5)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: milkStoolX + 1, y: milkStoolY + 3, width: 1.5, height: 4)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: milkStoolX + 5, y: milkStoolY + 3, width: 1.5, height: 4)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.20).opacity(0.8)))
                    // Soft doghouse near barn (map homestead cue)
                    let dhx = bx + bw * 0.22
                    let dhy = by + bh + 2
                    ctx.fill(Path(CGRect(x: dhx, y: dhy, width: 16, height: 10)), with: .color(Color(red: 0.62, green: 0.32, blue: 0.24).opacity(0.85)))
                    var dhRoof = Path()
                    dhRoof.move(to: CGPoint(x: dhx - 2, y: dhy))
                    dhRoof.addLine(to: CGPoint(x: dhx + 8, y: dhy - 6))
                    dhRoof.addLine(to: CGPoint(x: dhx + 18, y: dhy))
                    dhRoof.closeSubpath()
                    ctx.fill(dhRoof, with: .color(Color(red: 0.35, green: 0.30, blue: 0.26).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dhx + 4, y: dhy + 2, width: 8, height: 8)), with: .color(Color(red: 0.18, green: 0.14, blue: 0.12).opacity(0.8)))
                    // Soft farm dog by doghouse (map wildlife cue)
                    let farmDogX = dhx + 18
                    let farmDogY = dhy + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: farmDogX, y: farmDogY, width: 12, height: 7)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.28).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: farmDogX + 9, y: farmDogY - 1, width: 6, height: 5)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.28).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: farmDogX + 12, y: farmDogY + 1, width: 3, height: 1.5)), with: .color(Color(red: 0.35, green: 0.28, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: farmDogX + 2, y: farmDogY + 6, width: 2, height: 4)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.22).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: farmDogX + 7, y: farmDogY + 6, width: 2, height: 4)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.22).opacity(0.7)))
                    // Soft dog bowl by doghouse (map homestead cue)
                    let dogBowlX = dhx + 2
                    let dogBowlY = dhy + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: dogBowlX, y: dogBowlY, width: 8, height: 4)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dogBowlX + 1.5, y: dogBowlY + 0.5, width: 5, height: 2)), with: .color(Color(red: 0.70, green: 0.55, blue: 0.30).opacity(0.65)))
                    // Soft chew bone by dog bowl (map homestead cue)
                    let dogChewBoneX = dogBowlX + 10
                    let dogChewBoneY = dogBowlY + 1
                    ctx.fill(Path(roundedRect: CGRect(x: dogChewBoneX, y: dogChewBoneY, width: 9, height: 2.5), cornerRadius: 1), with: .color(Color(red: 0.90, green: 0.85, blue: 0.72).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dogChewBoneX - 1.5, y: dogChewBoneY - 1, width: 4, height: 4.5)), with: .color(Color(red: 0.90, green: 0.85, blue: 0.72).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: dogChewBoneX + 6.5, y: dogChewBoneY - 1, width: 4, height: 4.5)), with: .color(Color(red: 0.90, green: 0.85, blue: 0.72).opacity(0.85)))
                    // Soft lean-to shed by barn (map ranch cue)
                    let shedX = bx + bw * 0.78
                    let shedY = by + bh * 0.55
                    ctx.fill(Path(CGRect(x: shedX, y: shedY, width: 22, height: bh * 0.4)), with: .color(Color(red: 0.50, green: 0.42, blue: 0.32).opacity(0.8)))
                    var shRoof = Path()
                    shRoof.move(to: CGPoint(x: shedX - 2, y: shedY))
                    shRoof.addLine(to: CGPoint(x: shedX + 24, y: shedY + 4))
                    shRoof.addLine(to: CGPoint(x: shedX + 24, y: shedY + 8))
                    shRoof.addLine(to: CGPoint(x: shedX - 2, y: shedY + 4))
                    shRoof.closeSubpath()
                    ctx.fill(shRoof, with: .color(Color(red: 0.40, green: 0.32, blue: 0.24).opacity(0.85)))
                    // Soft barrel by lean-to (map ranch cue)
                    ctx.fill(Path(roundedRect: CGRect(x: shedX + 24, y: shedY + bh * 0.22, width: 10, height: 14), cornerRadius: 2), with: .color(Color(red: 0.48, green: 0.34, blue: 0.22).opacity(0.85)))
                    ctx.stroke(Path(ellipseIn: CGRect(x: shedX + 24, y: shedY + bh * 0.25, width: 10, height: 3)), with: .color(Color(red: 0.35, green: 0.25, blue: 0.15).opacity(0.5)), lineWidth: 1)
                    ctx.stroke(Path(ellipseIn: CGRect(x: shedX + 24, y: shedY + bh * 0.32, width: 10, height: 3)), with: .color(Color(red: 0.35, green: 0.25, blue: 0.15).opacity(0.5)), lineWidth: 1)
                    // Soft feed scoop hanging on lean-to (map ranch cue)
                    let feedScoopX = shedX + 4
                    let feedScoopY = shedY + 6
                    ctx.fill(Path(CGRect(x: feedScoopX, y: feedScoopY, width: 2, height: 10)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: feedScoopX - 3, y: feedScoopY + 8, width: 10, height: 6)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.28).opacity(0.85)))
                    // Soft feed scoop grain dusting (map ranch cue)
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: feedScoopX + CGFloat(i) * 2, y: feedScoopY + 14, width: 2, height: 1.5)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.35).opacity(0.55)))
                    }
                    // Soft oil lantern on lean-to post (map ranch cue)
                    let shedLanternX = shedX + 16
                    let shedLanternY = shedY + 2
                    ctx.fill(Path(CGRect(x: shedLanternX, y: shedLanternY, width: 6, height: 8)), with: .color(Color(red: 0.35, green: 0.32, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: shedLanternX + 1, y: shedLanternY + 1, width: 4, height: 5)), with: .color(Color(red: 1.0, green: 0.82, blue: 0.40).opacity(0.65)))
                    // Soft coil of baling wire on lean-to (map ranch cue)
                    let shedWireCoilX = shedX + 8
                    let shedWireCoilY = shedY + 14
                    ctx.stroke(Path(ellipseIn: CGRect(x: shedWireCoilX, y: shedWireCoilY, width: 8, height: 6)), with: .color(Color(red: 0.45, green: 0.45, blue: 0.48).opacity(0.75)), lineWidth: 1.5)
                    ctx.stroke(Path(ellipseIn: CGRect(x: shedWireCoilX + 1.5, y: shedWireCoilY + 1, width: 5, height: 4)), with: .color(Color(red: 0.45, green: 0.45, blue: 0.48).opacity(0.55)), lineWidth: 1)
                    // Soft farm cart (map wagon cue)
                    let cartX = bx - size.width * 0.08
                    let cartY = by + bh * 0.72
                    ctx.fill(Path(roundedRect: CGRect(x: cartX, y: cartY, width: 28, height: 12), cornerRadius: 2), with: .color(Color(red: 0.48, green: 0.34, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cartX + 2, y: cartY + 8, width: 10, height: 10)), with: .color(Color(red: 0.30, green: 0.28, blue: 0.26).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cartX + 16, y: cartY + 8, width: 10, height: 10)), with: .color(Color(red: 0.30, green: 0.28, blue: 0.26).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: cartX - 8, y: cartY + 4, width: 10, height: 2.5)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.75)))
                    // Soft spare wagon wheel leaning (map ranch cue)
                    let wheelLeanX = cartX - 14
                    let wheelLeanY = cartY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: wheelLeanX, y: wheelLeanY, width: 14, height: 14)), with: .color(Color(red: 0.35, green: 0.30, blue: 0.25).opacity(0.8)), lineWidth: 2)
                    ctx.stroke(Path(ellipseIn: CGRect(x: wheelLeanX + 3, y: wheelLeanY + 3, width: 8, height: 8)), with: .color(Color(red: 0.40, green: 0.35, blue: 0.28).opacity(0.6)), lineWidth: 1)
                    // Soft market crates on cart (map ranch cue)
                    ctx.fill(Path(roundedRect: CGRect(x: cartX + 4, y: cartY - 6, width: 10, height: 7), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.85)))
                    ctx.fill(Path(roundedRect: CGRect(x: cartX + 12, y: cartY - 5, width: 9, height: 6), cornerRadius: 1), with: .color(Color(red: 0.50, green: 0.36, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cartX + 6, y: cartY - 5, width: 4, height: 3)), with: .color(Color(red: 0.85, green: 0.25, blue: 0.20).opacity(0.7)))
                    // Soft feed sack on cart (map ranch cue)
                    let cartSackX = cartX + 18
                    let cartSackY = cartY - 8
                    ctx.fill(Path(ellipseIn: CGRect(x: cartSackX, y: cartSackY, width: 10, height: 8)), with: .color(Color(red: 0.70, green: 0.60, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: cartSackX + 2, y: cartSackY + 2, width: 6, height: 2)), with: .color(Color(red: 0.50, green: 0.40, blue: 0.25).opacity(0.55)))
                    // Soft woodpile by barn (map ranch cue)
                    for i in 0..<4 {
                        let lx = bx - 4 + CGFloat(i) * 5
                        ctx.fill(Path(roundedRect: CGRect(x: lx, y: by + bh - 8, width: 12, height: 4), cornerRadius: 1), with: .color(Color(red: 0.42, green: 0.30, blue: 0.18).opacity(0.8 - Double(i) * 0.05)))
                    }
                    ctx.fill(Path(roundedRect: CGRect(x: bx, y: by + bh - 12, width: 14, height: 4), cornerRadius: 1), with: .color(Color(red: 0.40, green: 0.28, blue: 0.16).opacity(0.75)))
                    // Soft chopping block + axe (map ranch cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + 16, y: by + bh - 6, width: 12, height: 7)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.25).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: bx + 20, y: by + bh - 18, width: 2, height: 14)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bx + 17, y: by + bh - 20, width: 8, height: 5)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.58).opacity(0.85)))
                    // Soft kindling bundle by block (map ranch cue)
                    let kindlingX = bx + 28
                    let kindlingY = by + bh - 10
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: kindlingX + CGFloat(i) * 2.5, y: kindlingY + CGFloat(i % 2), width: 2, height: 10)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.22).opacity(0.75)))
                    }
                    // Soft kindling twine wrap (map ranch cue)
                    let kindlingTwineX = kindlingX + 1
                    let kindlingTwineY = kindlingY + 4
                    ctx.stroke(Path(ellipseIn: CGRect(x: kindlingTwineX, y: kindlingTwineY, width: 9, height: 3)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.65)), lineWidth: 1.2)
                    // Soft grindstone by woodpile (map ranch cue)
                    let grindX = bx + 30
                    let grindY = by + bh - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: grindX, y: grindY, width: 14, height: 8)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.46).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: grindX + 5, y: grindY - 6, width: 2.5, height: 8)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.22).opacity(0.8)))
                    // Soft water drip cup under grindstone (map ranch cue)
                    let grindDripCupX = grindX + 10
                    let grindDripCupY = grindY + 6
                    ctx.fill(Path(roundedRect: CGRect(x: grindDripCupX, y: grindDripCupY, width: 5, height: 4), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: grindDripCupX + 0.5, y: grindDripCupY + 0.5, width: 4, height: 1.5)), with: .color(Color(red: 0.40, green: 0.58, blue: 0.70).opacity(0.4)))
                    // Soft compost heap (map homestead cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: bx - size.width * 0.06, y: by + bh - 6, width: 20, height: 12)), with: .color(Color(red: 0.38, green: 0.32, blue: 0.22).opacity(0.75)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bx - size.width * 0.055, y: by + bh - 8, width: 14, height: 8)), with: .color(Color(red: 0.32, green: 0.40, blue: 0.22).opacity(0.45)))
                    // Soft shovel stuck in compost (map ranch cue)
                    let compostShovelX = bx - size.width * 0.04
                    let compostShovelY = by + bh - 22
                    ctx.fill(Path(CGRect(x: compostShovelX, y: compostShovelY, width: 2, height: 16)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: compostShovelX - 3, y: compostShovelY + 14, width: 8, height: 5)), with: .color(Color(red: 0.50, green: 0.50, blue: 0.52).opacity(0.8)))
                    // Soft wheelbarrow by compost (map ranch cue)
                    let wbx = bx - size.width * 0.10
                    let wby = by + bh * 0.78
                    ctx.fill(Path(roundedRect: CGRect(x: wbx, y: wby, width: 16, height: 8), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.22, blue: 0.18).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: wbx + 10, y: wby + 4, width: 9, height: 9)), with: .color(Color(red: 0.28, green: 0.26, blue: 0.24).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: wbx - 8, y: wby + 1, width: 10, height: 2)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.75)))
                    // Soft compost fork tines peek in barrow (map ranch cue)
                    let barrowForkX = wbx + 3
                    let barrowForkY = wby - 6
                    ctx.fill(Path(CGRect(x: barrowForkX, y: barrowForkY, width: 1.5, height: 8)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.8)))
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: barrowForkX - 2 + CGFloat(i) * 2.5, y: barrowForkY - 1, width: 1.2, height: 5)), with: .color(Color(red: 0.50, green: 0.50, blue: 0.52).opacity(0.8)))
                    }
                    // Soft porch swing under the house eaves.
                    let swingX = hx - size.width * 0.04
                    let swingY = hy + size.height * 0.12
                    ctx.stroke(Path(CGRect(x: swingX, y: swingY, width: 1, height: 16)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.32)), lineWidth: 1)
                    ctx.stroke(Path(CGRect(x: swingX + 14, y: swingY, width: 1, height: 16)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.32)), lineWidth: 1)
                    ctx.fill(Path(roundedRect: CGRect(x: swingX - 2, y: swingY + 14, width: 18, height: 5), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.42, blue: 0.32)))
                    // Soft quilt square on porch swing seat (map homestead cue)
                    let swingQuiltX = swingX
                    let swingQuiltY = swingY + 14
                    ctx.fill(Path(CGRect(x: swingQuiltX, y: swingQuiltY, width: 7, height: 4)), with: .color(Color(red: 0.70, green: 0.35, blue: 0.40).opacity(0.75)))
                    ctx.fill(Path(CGRect(x: swingQuiltX + 7, y: swingQuiltY, width: 7, height: 4)), with: .color(Color(red: 0.40, green: 0.55, blue: 0.65).opacity(0.7)))
                    // Soft cat on porch (map homestead cue)
                    let catX = hx + size.width * 0.08
                    let catY = hy + size.height * 0.195
                    ctx.fill(Path(ellipseIn: CGRect(x: catX, y: catY, width: 10, height: 6)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: catX + 7, y: catY - 1, width: 5, height: 4.5)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: catX - 3, y: catY + 1, width: 4, height: 1.5)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.25).opacity(0.8)))
                    // Soft cat food bowl on porch (map homestead cue)
                    let catBowlX = catX - 8
                    let catBowlY = catY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: catBowlX, y: catBowlY, width: 7, height: 4)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: catBowlX + 1.5, y: catBowlY + 0.5, width: 4, height: 2)), with: .color(Color(red: 0.70, green: 0.55, blue: 0.30).opacity(0.7)))
                    // Soft yarn ball by porch cat (map homestead cue)
                    let porchYarnX = catX + 12
                    let porchYarnY = catY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: porchYarnX, y: porchYarnY, width: 6, height: 5)), with: .color(Color(red: 0.75, green: 0.30, blue: 0.45).opacity(0.85)))
                    ctx.stroke(Path(ellipseIn: CGRect(x: porchYarnX + 1, y: porchYarnY + 1, width: 4, height: 3)), with: .color(Color(red: 0.60, green: 0.20, blue: 0.35).opacity(0.55)), lineWidth: 0.8)
                    // Soft yarn strand trailing from ball (map homestead cue)
                    let porchYarnStrandX = porchYarnX + 5
                    let porchYarnStrandY = porchYarnY + 3
                    ctx.stroke({
                        var yarnStrand = Path()
                        yarnStrand.move(to: CGPoint(x: porchYarnStrandX, y: porchYarnStrandY))
                        yarnStrand.addQuadCurve(to: CGPoint(x: porchYarnStrandX + 8, y: porchYarnStrandY + 4), control: CGPoint(x: porchYarnStrandX + 4, y: porchYarnStrandY + 6))
                        return yarnStrand
                    }(), with: .color(Color(red: 0.75, green: 0.30, blue: 0.45).opacity(0.65)), lineWidth: 1)
                    // Soft knitting needle through yarn ball (map homestead cue)
                    let porchKnitNeedleX = porchYarnX - 2
                    let porchKnitNeedleY = porchYarnY + 1
                    ctx.fill(Path(CGRect(x: porchKnitNeedleX, y: porchKnitNeedleY, width: 12, height: 1.2)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.58).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: porchKnitNeedleX - 1.5, y: porchKnitNeedleY - 1, width: 3, height: 3)), with: .color(Color(red: 0.70, green: 0.45, blue: 0.30).opacity(0.85)))
                    // Soft second knitting needle crossed under yarn (map homestead cue)
                    let porchKnitNeedleTwoX = porchYarnX - 1
                    let porchKnitNeedleTwoY = porchYarnY + 3
                    ctx.fill(Path(CGRect(x: porchKnitNeedleTwoX, y: porchKnitNeedleTwoY, width: 11, height: 1.1)), with: .color(Color(red: 0.52, green: 0.52, blue: 0.55).opacity(0.8)))
                    // Soft stitch marker ring on yarn (map homestead cue)
                    let porchStitchMarkerX = porchYarnX + 4
                    let porchStitchMarkerY = porchYarnY - 1
                    ctx.stroke(Path(ellipseIn: CGRect(x: porchStitchMarkerX, y: porchStitchMarkerY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.25, green: 0.55, blue: 0.75).opacity(0.85)), lineWidth: 1.2)
                    // Soft yarn label tag tucked under ball (map homestead cue)
                    let porchYarnLabelTagX = porchYarnX + 1
                    let porchYarnLabelTagY = porchYarnY + 5
                    ctx.fill(Path(roundedRect: CGRect(x: porchYarnLabelTagX, y: porchYarnLabelTagY, width: 6, height: 3), cornerRadius: 0.5), with: .color(Color(red: 0.92, green: 0.88, blue: 0.75).opacity(0.85)))
                    // Soft yarn darning egg beside ball (map homestead cue)
                    let porchDarningEggX = porchYarnX - 6
                    let porchDarningEggY = porchYarnY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchDarningEggX, y: porchDarningEggY, width: 5, height: 4)), with: .color(Color(red: 0.82, green: 0.72, blue: 0.48).opacity(0.85)))
                    // Soft thimble by darning egg (map homestead cue)
                    let porchThimbleX = porchDarningEggX - 4
                    let porchThimbleY = porchDarningEggY + 1
                    ctx.fill(Path(roundedRect: CGRect(x: porchThimbleX, y: porchThimbleY, width: 3, height: 3.5), cornerRadius: 0.8), with: .color(Color(red: 0.70, green: 0.72, blue: 0.75).opacity(0.85)))
                    // Soft sewing pin cushion (map homestead cue)
                    let porchPinCushionX = porchThimbleX - 5
                    let porchPinCushionY = porchThimbleY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchPinCushionX, y: porchPinCushionY, width: 4, height: 3)), with: .color(Color(red: 0.72, green: 0.28, blue: 0.32).opacity(0.8)))
                    // Soft threaded needle tip (map homestead cue)
                    let porchNeedleTipX = porchPinCushionX + 1
                    let porchNeedleTipY = porchPinCushionY - 3
                    ctx.fill(Path(CGRect(x: porchNeedleTipX, y: porchNeedleTipY, width: 1, height: 4)), with: .color(Color(red: 0.72, green: 0.74, blue: 0.78).opacity(0.85)))
                    // Soft scrap thread curl (map homestead cue)
                    let porchThreadCurlX = porchNeedleTipX + 2
                    let porchThreadCurlY = porchNeedleTipY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: porchThreadCurlX, y: porchThreadCurlY, width: 4, height: 3)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.45).opacity(0.65)), lineWidth: 0.9)
                    // Soft button tin lid (map homestead cue)
                    let porchButtonTinLidX = porchThreadCurlX - 5
                    let porchButtonTinLidY = porchThreadCurlY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: porchButtonTinLidX, y: porchButtonTinLidY, width: 4, height: 2.5)), with: .color(Color(red: 0.62, green: 0.64, blue: 0.66).opacity(0.8)))
                    // Soft spool end disc (map homestead cue)
                    let porchSpoolEndDiscX = porchButtonTinLidX - 4
                    let porchSpoolEndDiscY = porchButtonTinLidY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSpoolEndDiscX, y: porchSpoolEndDiscY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.72, green: 0.58, blue: 0.40).opacity(0.8)))
                    // Soft measuring tape curl (map homestead cue)
                    let porchMeasuringTapeCurlX = porchSpoolEndDiscX - 5
                    let porchMeasuringTapeCurlY = porchSpoolEndDiscY + 2
                    ctx.fill(Path(roundedRect: CGRect(x: porchMeasuringTapeCurlX, y: porchMeasuringTapeCurlY, width: 5, height: 2), cornerRadius: 0.6), with: .color(Color(red: 0.88, green: 0.72, blue: 0.28).opacity(0.8)))
                    // Soft chalk nub stub (map homestead cue)
                    let porchChalkNubStubX = porchMeasuringTapeCurlX - 3
                    let porchChalkNubStubY = porchMeasuringTapeCurlY - 2
                    ctx.fill(Path(CGRect(x: porchChalkNubStubX, y: porchChalkNubStubY, width: 2.5, height: 1.5)), with: .color(Color(red: 0.90, green: 0.90, blue: 0.88).opacity(0.85)))
                    // Soft seam ripper tip (map homestead cue)
                    let porchSeamRipperTipX = porchChalkNubStubX - 4
                    let porchSeamRipperTipY = porchChalkNubStubY + 1
                    ctx.fill(Path(CGRect(x: porchSeamRipperTipX, y: porchSeamRipperTipY, width: 3.5, height: 1.2)), with: .color(Color(red: 0.55, green: 0.58, blue: 0.62).opacity(0.8)))
                    // Soft safety pin open loop (map homestead cue)
                    let porchSafetyPinOpenLoopX = porchSeamRipperTipX - 3
                    let porchSafetyPinOpenLoopY = porchSeamRipperTipY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: porchSafetyPinOpenLoopX, y: porchSafetyPinOpenLoopY, width: 3.5, height: 2.5)), with: .color(Color(red: 0.65, green: 0.66, blue: 0.68).opacity(0.75)), lineWidth: 0.9)
                    // Soft beeswax cake nub (map homestead cue)
                    let porchBeeswaxCakeNubX = porchSafetyPinOpenLoopX - 4
                    let porchBeeswaxCakeNubY = porchSafetyPinOpenLoopY
                    ctx.fill(Path(roundedRect: CGRect(x: porchBeeswaxCakeNubX, y: porchBeeswaxCakeNubY, width: 3.5, height: 2.5), cornerRadius: 0.6), with: .color(Color(red: 0.88, green: 0.72, blue: 0.28).opacity(0.8)))
                    // Soft thimble dent mark (map homestead cue)
                    let porchThimbleDentMarkX = porchBeeswaxCakeNubX - 3
                    let porchThimbleDentMarkY = porchBeeswaxCakeNubY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchThimbleDentMarkX, y: porchThimbleDentMarkY, width: 2.5, height: 2.8)), with: .color(Color(red: 0.62, green: 0.64, blue: 0.68).opacity(0.75)))
                    // Soft spool thread nub (map homestead cue)
                    let porchSpoolThreadNubX = porchThimbleDentMarkX - 4
                    let porchSpoolThreadNubY = porchThimbleDentMarkY
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSpoolThreadNubX, y: porchSpoolThreadNubY, width: 3, height: 3)), with: .color(Color(red: 0.55, green: 0.22, blue: 0.28).opacity(0.7)))
                    // Soft needle eye glint (map homestead cue)
                    let porchNeedleEyeGlintX = porchSpoolThreadNubX - 3
                    let porchNeedleEyeGlintY = porchSpoolThreadNubY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchNeedleEyeGlintX, y: porchNeedleEyeGlintY, width: 2, height: 1.5)), with: .color(Color(red: 0.72, green: 0.74, blue: 0.76).opacity(0.8)))
                    // Soft pin cushion dot (map homestead cue)
                    let porchPinCushionDotX = porchNeedleEyeGlintX - 4
                    let porchPinCushionDotY = porchNeedleEyeGlintY
                    ctx.fill(Path(ellipseIn: CGRect(x: porchPinCushionDotX, y: porchPinCushionDotY, width: 3, height: 2.5)), with: .color(Color(red: 0.72, green: 0.28, blue: 0.35).opacity(0.75)))
                    // Soft scissor tip glint (map homestead cue)
                    let porchScissorTipGlintX = porchPinCushionDotX - 3
                    let porchScissorTipGlintY = porchPinCushionDotY + 2
                    ctx.fill(Path(CGRect(x: porchScissorTipGlintX, y: porchScissorTipGlintY, width: 4, height: 1)), with: .color(Color(red: 0.68, green: 0.70, blue: 0.72).opacity(0.8)))
                    // Soft thimble ridge mark (map homestead cue)
                    let porchThimbleRidgeX = porchScissorTipGlintX - 2
                    let porchThimbleRidgeY = porchScissorTipGlintY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchThimbleRidgeX, y: porchThimbleRidgeY, width: 2.2, height: 2.5)), with: .color(Color(red: 0.58, green: 0.60, blue: 0.64).opacity(0.7)))
                    // Soft button box lid (map homestead cue)
                    let porchButtonBoxLidX = porchThimbleRidgeX - 4
                    let porchButtonBoxLidY = porchThimbleRidgeY
                    ctx.fill(Path(roundedRect: CGRect(x: porchButtonBoxLidX, y: porchButtonBoxLidY, width: 3.5, height: 2.2), cornerRadius: 0.5), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.75)))
                    // Soft needle cushion pin (map homestead cue)
                    let porchNeedleCushionPinX = porchButtonBoxLidX - 3
                    let porchNeedleCushionPinY = porchButtonBoxLidY + 1
                    ctx.fill(Path(CGRect(x: porchNeedleCushionPinX, y: porchNeedleCushionPinY, width: 1, height: 3.5)), with: .color(Color(red: 0.70, green: 0.70, blue: 0.72).opacity(0.8)))
                    // Soft spool end flange (map homestead cue)
                    let porchSpoolEndFlangeX = porchNeedleCushionPinX - 3
                    let porchSpoolEndFlangeY = porchNeedleCushionPinY
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSpoolEndFlangeX, y: porchSpoolEndFlangeY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.75)))
                    // Soft tape measure hook (map homestead cue)
                    let porchTapeMeasureHookX = porchSpoolEndFlangeX - 3
                    let porchTapeMeasureHookY = porchSpoolEndFlangeY + 1
                    ctx.fill(Path(CGRect(x: porchTapeMeasureHookX, y: porchTapeMeasureHookY, width: 2.5, height: 1.2)), with: .color(Color(red: 0.72, green: 0.55, blue: 0.20).opacity(0.8)))
                    // Soft pincushion tuft (map homestead cue)
                    let porchPincushionTuftX = porchTapeMeasureHookX - 3
                    let porchPincushionTuftY = porchTapeMeasureHookY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchPincushionTuftX, y: porchPincushionTuftY, width: 2.8, height: 2.5)), with: .color(Color(red: 0.65, green: 0.25, blue: 0.35).opacity(0.7)))
                    // Soft porch thimble rim shine (map homestead cue)
                    let porchThimbleRimShineX = porchPincushionTuftX + 3
                    let porchThimbleRimShineY = porchPincushionTuftY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchThimbleRimShineX, y: porchThimbleRimShineY, width: 2.4, height: 2.2)), with: .color(Color(red: 0.70, green: 0.72, blue: 0.74).opacity(0.7)))
                    // Soft porch button jar lid (map homestead cue)
                    let porchButtonJarLidX = porchThimbleRimShineX - 4
                    let porchButtonJarLidY = porchThimbleRimShineY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchButtonJarLidX, y: porchButtonJarLidY, width: 2.6, height: 1.4)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.28).opacity(0.7)))
                    // Soft porch sewing needle eye (map homestead cue)
                    let porchSewingNeedleEyeX = porchButtonJarLidX + 3
                    let porchSewingNeedleEyeY = porchButtonJarLidY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSewingNeedleEyeX, y: porchSewingNeedleEyeY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.62, green: 0.64, blue: 0.66).opacity(0.7)))
                    // Soft porch spool thread tail (map homestead cue)
                    let porchSpoolThreadTailX = porchSewingNeedleEyeX - 3
                    let porchSpoolThreadTailY = porchSewingNeedleEyeY + 2
                    ctx.fill(Path(CGRect(x: porchSpoolThreadTailX, y: porchSpoolThreadTailY, width: 4, height: 1)), with: .color(Color(red: 0.70, green: 0.35, blue: 0.30).opacity(0.65)))
                    // Soft porch canning lid ring (map homestead cue)
                    let porchCanningLidRingX = porchSpoolThreadTailX + 2
                    let porchCanningLidRingY = porchSpoolThreadTailY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchCanningLidRingX, y: porchCanningLidRingY, width: 2.8, height: 1.4)), with: .color(Color(red: 0.55, green: 0.58, blue: 0.52).opacity(0.7)))
                    // Soft porch herb pot rim (map homestead cue)
                    let porchHerbPotRimX = porchCanningLidRingX - 3
                    let porchHerbPotRimY = porchCanningLidRingY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchHerbPotRimX, y: porchHerbPotRimY, width: 3, height: 1.5)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.30).opacity(0.65)))
                    // Soft porch seed packet edge (map homestead cue)
                    let porchSeedPacketEdgeX = porchHerbPotRimX + 3
                    let porchSeedPacketEdgeY = porchHerbPotRimY - 2
                    ctx.fill(Path(CGRect(x: porchSeedPacketEdgeX, y: porchSeedPacketEdgeY, width: 2.5, height: 2)), with: .color(Color(red: 0.85, green: 0.78, blue: 0.55).opacity(0.65)))
                    // Soft porch clothes pin spring (map homestead cue)
                    let porchClothesPinSpringX = porchSeedPacketEdgeX - 2
                    let porchClothesPinSpringY = porchSeedPacketEdgeY + 3
                    ctx.fill(Path(CGRect(x: porchClothesPinSpringX, y: porchClothesPinSpringY, width: 2.2, height: 1.1)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.7)))
                    // Soft porch thimble dimple (map homestead cue)
                    let porchThimbleDimpleX = porchClothesPinSpringX + 3
                    let porchThimbleDimpleY = porchClothesPinSpringY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: porchThimbleDimpleX, y: porchThimbleDimpleY, width: 2, height: 2)), with: .color(Color(red: 0.68, green: 0.70, blue: 0.72).opacity(0.65)))
                    // Soft porch spool flange edge (map homestead cue)
                    let porchSpoolFlangeEdgeX = porchThimbleDimpleX - 3
                    let porchSpoolFlangeEdgeY = porchThimbleDimpleY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSpoolFlangeEdgeX, y: porchSpoolFlangeEdgeY, width: 2.6, height: 1.4)), with: .color(Color(red: 0.52, green: 0.48, blue: 0.42).opacity(0.7)))
                    // Soft porch button thread tail (map homestead cue)
                    let porchButtonThreadTailX = porchSpoolFlangeEdgeX + 2
                    let porchButtonThreadTailY = porchSpoolFlangeEdgeY + 2
                    ctx.fill(Path(CGRect(x: porchButtonThreadTailX, y: porchButtonThreadTailY, width: 3.5, height: 1)), with: .color(Color(red: 0.65, green: 0.30, blue: 0.28).opacity(0.6)))
                    // Soft porch pin cushion bead (map homestead cue)
                    let porchPinCushionBeadX = porchButtonThreadTailX - 2
                    let porchPinCushionBeadY = porchButtonThreadTailY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchPinCushionBeadX, y: porchPinCushionBeadY, width: 2, height: 2)), with: .color(Color(red: 0.70, green: 0.35, blue: 0.40).opacity(0.65)))
                    // Soft porch tape end clip (map homestead cue)
                    let porchTapeEndClipX = porchPinCushionBeadX + 3
                    let porchTapeEndClipY = porchPinCushionBeadY + 1
                    ctx.fill(Path(CGRect(x: porchTapeEndClipX, y: porchTapeEndClipY, width: 2.2, height: 1.2)), with: .color(Color(red: 0.70, green: 0.55, blue: 0.25).opacity(0.7)))
                    // Soft porch spool thread knot (map homestead cue)
                    let porchSpoolThreadKnotX = porchTapeEndClipX - 2
                    let porchSpoolThreadKnotY = porchTapeEndClipY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: porchSpoolThreadKnotX, y: porchSpoolThreadKnotY, width: 1.9, height: 1.9)), with: .color(Color(red: 0.75, green: 0.70, blue: 0.55).opacity(0.65)))
                    // Soft picnic table near house (map homestead cue)
                    let ptx = hx - size.width * 0.06
                    let pty = hy + size.height * 0.205
                    ctx.fill(Path(CGRect(x: ptx, y: pty, width: 18, height: 3)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: ptx + 2, y: pty + 3, width: 2.5, height: 6)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: ptx + 13, y: pty + 3, width: 2.5, height: 6)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: ptx - 2, y: pty + 4, width: 22, height: 2)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.7)))
                    // Soft lemonade pitcher on picnic table (map homestead cue)
                    let pitcherX = ptx + 6
                    let pitcherY = pty - 6
                    ctx.fill(Path(roundedRect: CGRect(x: pitcherX, y: pitcherY, width: 5, height: 7), cornerRadius: 1), with: .color(Color(red: 0.95, green: 0.92, blue: 0.80).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: pitcherX + 1, y: pitcherY + 1, width: 3, height: 3)), with: .color(Color(red: 0.95, green: 0.85, blue: 0.35).opacity(0.7)))
                    // Soft checked napkin under pitcher (map homestead cue)
                    let picnicNapkinX = pitcherX - 3
                    let picnicNapkinY = pty - 1
                    ctx.fill(Path(roundedRect: CGRect(x: picnicNapkinX, y: picnicNapkinY, width: 11, height: 3), cornerRadius: 0.5), with: .color(Color(red: 0.90, green: 0.88, blue: 0.82).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: picnicNapkinX + 1, y: picnicNapkinY + 1, width: 9, height: 0.8)), with: .color(Color(red: 0.75, green: 0.25, blue: 0.22).opacity(0.45)))
                    // Soft rain barrel by house (map homestead cue)
                    let rbx = hx + size.width * 0.18
                    let rby = hy + size.height * 0.14
                    ctx.fill(Path(roundedRect: CGRect(x: rbx, y: rby, width: 10, height: 14), cornerRadius: 2), with: .color(Color(red: 0.40, green: 0.45, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx - 1, y: rby - 2, width: 12, height: 5)), with: .color(Color(red: 0.35, green: 0.40, blue: 0.34).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx + 2, y: rby, width: 6, height: 3)), with: .color(Color(red: 0.40, green: 0.58, blue: 0.70).opacity(0.45)))
                    // Soft downspout into barrel (map homestead cue)
                    let downspoutX = rbx + 4
                    let downspoutY = hy - size.height * 0.02
                    ctx.fill(Path(CGRect(x: downspoutX, y: downspoutY, width: 2, height: rby - downspoutY + 2)), with: .color(Color(red: 0.45, green: 0.48, blue: 0.42).opacity(0.7)))
                    // Soft garden hose coiled by barrel (map homestead cue)
                    let hoseX = rbx - 8
                    let hoseY = rby + 10
                    ctx.stroke(Path(ellipseIn: CGRect(x: hoseX, y: hoseY, width: 10, height: 8)), with: .color(Color(red: 0.25, green: 0.45, blue: 0.30).opacity(0.75)), lineWidth: 2)
                    ctx.stroke(Path(ellipseIn: CGRect(x: hoseX + 2, y: hoseY + 1, width: 6, height: 5)), with: .color(Color(red: 0.25, green: 0.45, blue: 0.30).opacity(0.6)), lineWidth: 1.5)
                    // Soft clothesline (map homestead cue)
                    let clY = hy + size.height * 0.02
                    ctx.stroke({
                        var line = Path()
                        line.move(to: CGPoint(x: hx + size.width * 0.18, y: clY))
                        line.addLine(to: CGPoint(x: hx + size.width * 0.28, y: clY + 2))
                        return line
                    }(), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.7)), lineWidth: 1)
                    for i in 0..<3 {
                        let cx = hx + size.width * (0.19 + CGFloat(i) * 0.03)
                        ctx.fill(Path(CGRect(x: cx, y: clY + 2, width: 8, height: 10)), with: .color(Color(red: 0.85 - Double(i) * 0.1, green: 0.82, blue: 0.75).opacity(0.75)))
                    }
                    // Soft clothespin row on line (map homestead cue)
                    for i in 0..<4 {
                        let pinX = hx + size.width * (0.185 + CGFloat(i) * 0.022)
                        ctx.fill(Path(CGRect(x: pinX, y: clY, width: 1.5, height: 4)), with: .color(Color(red: 0.55, green: 0.22, blue: 0.20).opacity(0.8)))
                    }
                    // Soft laundry basket under line (map homestead cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.20, y: clY + 14, width: 12, height: 7)), with: .color(Color(red: 0.72, green: 0.62, blue: 0.45).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.21, y: clY + 13, width: 10, height: 4)), with: .color(Color.white.opacity(0.55)))
                    // Soft soap bar by laundry basket (map homestead cue)
                    let soapBarX = hx + size.width * 0.235
                    let soapBarY = clY + 16
                    ctx.fill(Path(roundedRect: CGRect(x: soapBarX, y: soapBarY, width: 6, height: 3), cornerRadius: 1), with: .color(Color(red: 0.90, green: 0.88, blue: 0.82).opacity(0.85)))
                    // Soft washboard lean by laundry basket (map homestead cue)
                    let laundryWashboardX = hx + size.width * 0.195
                    let laundryWashboardY = clY + 12
                    ctx.fill(Path(roundedRect: CGRect(x: laundryWashboardX, y: laundryWashboardY, width: 8, height: 12), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.45, blue: 0.30).opacity(0.8)))
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: laundryWashboardX + 1, y: laundryWashboardY + 2 + CGFloat(i) * 2.2, width: 6, height: 1)), with: .color(Color(red: 0.70, green: 0.68, blue: 0.62).opacity(0.55)))
                    }
                    // Soft sparrow on clothesline (map wildlife cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.22, y: clY - 3, width: 6, height: 4)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.32).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hx + size.width * 0.225, y: clY - 5, width: 3.5, height: 3)), with: .color(Color(red: 0.42, green: 0.35, blue: 0.28).opacity(0.85)))
                    // Soft birdbath near house (map homestead cue)
                    let bbx = hx + size.width * 0.02
                    let bby = hy + size.height * 0.20
                    ctx.fill(Path(CGRect(x: bbx + 4, y: bby, width: 3, height: 10)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bbx, y: bby - 4, width: 12, height: 6)), with: .color(Color(red: 0.60, green: 0.58, blue: 0.54).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: bbx + 2, y: bby - 3, width: 8, height: 3)), with: .color(Color(red: 0.40, green: 0.62, blue: 0.75).opacity(0.55)))
                    // Soft robin on birdbath rim (map wildlife cue)
                    let robinX = bbx + 8
                    let robinY = bby - 6
                    ctx.fill(Path(ellipseIn: CGRect(x: robinX, y: robinY, width: 5, height: 3.5)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.22).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: robinX + 3, y: robinY - 1, width: 3.5, height: 3)), with: .color(Color(red: 0.50, green: 0.32, blue: 0.20).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: robinX + 1, y: robinY + 1, width: 3, height: 2)), with: .color(Color(red: 0.85, green: 0.35, blue: 0.20).opacity(0.85)))
                    // Soft wind chime by porch (map homestead cue)
                    let chimex = hx + size.width * 0.16
                    let chimey = hy + size.height * 0.02
                    ctx.stroke({
                        var line = Path()
                        line.move(to: CGPoint(x: chimex, y: chimey))
                        line.addLine(to: CGPoint(x: chimex, y: chimey + 6))
                        return line
                    }(), with: .color(Color(red: 0.50, green: 0.45, blue: 0.40).opacity(0.7)), lineWidth: 1)
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: chimex - 4 + CGFloat(i) * 2.5, y: chimey + 6, width: 1.5, height: 8 + CGFloat(i % 2))), with: .color(Color(red: 0.70, green: 0.65, blue: 0.40).opacity(0.75)))
                    }
                    // Soft porch thermometer on house wall (map homestead cue)
                    let porchThermoX = hx + size.width * 0.02
                    let porchThermoY = hy + size.height * 0.05
                    ctx.fill(Path(roundedRect: CGRect(x: porchThermoX, y: porchThermoY, width: 3, height: 12), cornerRadius: 1), with: .color(Color(red: 0.85, green: 0.85, blue: 0.82).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: porchThermoX + 1, y: porchThermoY + 3, width: 1, height: 7)), with: .color(Color(red: 0.85, green: 0.25, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: porchThermoX + 0.2, y: porchThermoY + 9, width: 2.6, height: 2.6)), with: .color(Color(red: 0.85, green: 0.25, blue: 0.20).opacity(0.85)))
                    // Soft bicycle leaning by house (map homestead cue)
                    let bikx = hx - size.width * 0.02
                    let biky = hy + size.height * 0.18
                    ctx.stroke(Path(ellipseIn: CGRect(x: bikx, y: biky, width: 10, height: 10)), with: .color(Color(red: 0.30, green: 0.30, blue: 0.32).opacity(0.7)), lineWidth: 1.5)
                    ctx.stroke(Path(ellipseIn: CGRect(x: bikx + 12, y: biky, width: 10, height: 10)), with: .color(Color(red: 0.30, green: 0.30, blue: 0.32).opacity(0.7)), lineWidth: 1.5)
                    ctx.stroke({
                        var frame = Path()
                        frame.move(to: CGPoint(x: bikx + 5, y: biky + 2))
                        frame.addLine(to: CGPoint(x: bikx + 14, y: biky + 2))
                        frame.addLine(to: CGPoint(x: bikx + 10, y: biky - 6))
                        return frame
                    }(), with: .color(Color(red: 0.55, green: 0.22, blue: 0.20).opacity(0.75)), lineWidth: 1.5)
                    // Soft bike basket with flowers (map homestead cue)
                    ctx.fill(Path(ellipseIn: CGRect(x: bikx + 12, y: biky - 4, width: 8, height: 5)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.8)))
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: bikx + 13 + CGFloat(i) * 2, y: biky - 6, width: 3, height: 3)), with: .color(Color(red: 0.85, green: 0.40 + Double(i) * 0.1, blue: 0.55).opacity(0.75)))
                    }
                    // Player Morgan waiting in pasture (Theme coat from creator).
                    let mx = size.width * 0.72
                    let my = size.height * 0.58
                    let coats = Theme.horseCoat(save.activeHorse?.coat ?? .bay)
                    let body = Color(uiColor: coats.body)
                    let mane = Color(uiColor: coats.mane)
                    // Soft round paddock ring (map arena cue — faint)
                    ctx.stroke(Path(ellipseIn: CGRect(x: mx - 28, y: my - 8, width: 90, height: 48)), with: .color(Color(red: 0.50, green: 0.40, blue: 0.28).opacity(0.35)), lineWidth: 2)
                    ctx.stroke(Path(ellipseIn: CGRect(x: mx - 18, y: my - 2, width: 70, height: 36)), with: .color(Color(red: 0.50, green: 0.40, blue: 0.28).opacity(0.22)), lineWidth: 1.5)
                    // Soft hitching post by paddock (map ranch cue)
                    let hpx = mx - 32
                    let hpy = my + 6
                    ctx.fill(Path(CGRect(x: hpx, y: hpy, width: 3, height: 16)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.24).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: hpx - 4, y: hpy + 2, width: 11, height: 2.5)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.24).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: hpx + 6, y: hpy + 1, width: 5, height: 4)), with: .color(Color(red: 0.55, green: 0.22, blue: 0.18).opacity(0.7)))
                    // Soft lead rope coiled on hitch (map ranch cue)
                    ctx.stroke(Path(ellipseIn: CGRect(x: hpx - 2, y: hpy + 8, width: 8, height: 6)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.65)), lineWidth: 1.5)
                    // Soft fly mask draped on hitch rail (map ranch cue)
                    let hitchFlyMaskX = hpx + 8
                    let hitchFlyMaskY = hpy - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchFlyMaskX, y: hitchFlyMaskY, width: 10, height: 7)), with: .color(Color(red: 0.25, green: 0.35, blue: 0.55).opacity(0.75)))
                    ctx.fill(Path(CGRect(x: hitchFlyMaskX + 2, y: hitchFlyMaskY + 6, width: 6, height: 4)), with: .color(Color(red: 0.22, green: 0.30, blue: 0.48).opacity(0.65)))
                    // Soft curry comb on hitch rail (map ranch cue)
                    let hitchCurryCombX = hpx - 10
                    let hitchCurryCombY = hpy + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchCurryCombX, y: hitchCurryCombY, width: 7, height: 5)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.22).opacity(0.85)))
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: hitchCurryCombX + 1 + CGFloat(i) * 1.2, y: hitchCurryCombY + 4, width: 0.8, height: 2.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.7)))
                    }
                    // Soft hoof pick beside curry comb (map ranch cue)
                    let hitchHoofPickX = hitchCurryCombX - 8
                    let hitchHoofPickY = hitchCurryCombY + 1
                    ctx.fill(Path(CGRect(x: hitchHoofPickX, y: hitchHoofPickY, width: 1.5, height: 9)), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: hitchHoofPickX - 2, y: hitchHoofPickY + 7, width: 5, height: 1.5)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.85)))
                    // Soft sweat scraper lean on hitch rail (map ranch cue)
                    let hitchSweatScraperX = hitchCurryCombX + 10
                    let hitchSweatScraperY = hitchCurryCombY
                    ctx.fill(Path(CGRect(x: hitchSweatScraperX, y: hitchSweatScraperY, width: 1.8, height: 11)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.45).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: hitchSweatScraperX - 3, y: hitchSweatScraperY, width: 7, height: 2)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.85)))
                    // Soft lead rope coil on hitch (map ranch cue)
                    let hitchLeadRopeCoilX = hitchSweatScraperX + 8
                    let hitchLeadRopeCoilY = hitchSweatScraperY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchLeadRopeCoilX, y: hitchLeadRopeCoilY, width: 7, height: 6)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.8)), lineWidth: 1.5)
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchLeadRopeCoilX + 1, y: hitchLeadRopeCoilY + 1, width: 5, height: 4)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.25).opacity(0.7)), lineWidth: 1.2)
                    // Soft lead snap hook on coil (map ranch cue)
                    let hitchLeadSnapHookX = hitchLeadRopeCoilX + 5
                    let hitchLeadSnapHookY = hitchLeadRopeCoilY + 5
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchLeadSnapHookX, y: hitchLeadSnapHookY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.55, green: 0.55, blue: 0.52).opacity(0.85)), lineWidth: 1.3)
                    // Soft hitch rail bolt head (map ranch cue)
                    let hitchRailBoltHeadX = hitchLeadRopeCoilX - 4
                    let hitchRailBoltHeadY = hitchLeadRopeCoilY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRailBoltHeadX, y: hitchRailBoltHeadY, width: 3, height: 3)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.85)))
                    // Soft hitch post wrap scrap (map ranch cue)
                    let hitchPostWrapScrapX = hitchRailBoltHeadX - 6
                    let hitchPostWrapScrapY = hitchRailBoltHeadY + 4
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchPostWrapScrapX, y: hitchPostWrapScrapY, width: 5, height: 3)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.25).opacity(0.7)), lineWidth: 1.2)
                    // Soft hitch rail end cap (map ranch cue)
                    let hitchRailEndCapX = hitchPostWrapScrapX - 3
                    let hitchRailEndCapY = hitchPostWrapScrapY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRailEndCapX, y: hitchRailEndCapY, width: 3, height: 3)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.24).opacity(0.8)))
                    // Soft hitch post grain nick (map ranch cue)
                    let hitchPostGrainNickX = hitchRailEndCapX + 1
                    let hitchPostGrainNickY = hitchRailEndCapY + 5
                    ctx.fill(Path(CGRect(x: hitchPostGrainNickX, y: hitchPostGrainNickY, width: 1.2, height: 4)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.55)))
                    // Soft hitch ground ring shadow (map ranch cue)
                    let hitchGroundRingX = hitchPostGrainNickX - 2
                    let hitchGroundRingY = hitchPostGrainNickY + 5
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchGroundRingX, y: hitchGroundRingY, width: 6, height: 2.5)), with: .color(Color(red: 0.25, green: 0.22, blue: 0.16).opacity(0.4)), lineWidth: 0.9)
                    // Soft hitch rail sap stain (map ranch cue)
                    let hitchRailSapStainX = hitchGroundRingX + 2
                    let hitchRailSapStainY = hitchGroundRingY - 6
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRailSapStainX, y: hitchRailSapStainY, width: 2.5, height: 3)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.25).opacity(0.5)))
                    // Soft hitch rope fray tip (map ranch cue)
                    let hitchRopeFrayTipX = hitchRailSapStainX + 4
                    let hitchRopeFrayTipY = hitchRailSapStainY + 2
                    ctx.fill(Path(CGRect(x: hitchRopeFrayTipX, y: hitchRopeFrayTipY, width: 3, height: 1.2)), with: .color(Color(red: 0.62, green: 0.52, blue: 0.36).opacity(0.7)))
                    // Soft hitch post knot hole (map ranch cue)
                    let hitchPostKnotHoleX = hitchRopeFrayTipX - 5
                    let hitchPostKnotHoleY = hitchRopeFrayTipY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchPostKnotHoleX, y: hitchPostKnotHoleY, width: 2.5, height: 2)), with: .color(Color(red: 0.32, green: 0.24, blue: 0.16).opacity(0.55)))
                    // Soft hitch ring wear shine (map ranch cue)
                    let hitchRingWearShineX = hitchPostKnotHoleX + 3
                    let hitchRingWearShineY = hitchPostKnotHoleY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRingWearShineX, y: hitchRingWearShineY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.70, green: 0.68, blue: 0.62).opacity(0.75)))
                    // Soft hitch post base soil mound (map ranch cue)
                    let hitchPostBaseSoilX = hitchRingWearShineX - 2
                    let hitchPostBaseSoilY = hitchRingWearShineY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchPostBaseSoilX, y: hitchPostBaseSoilY, width: 6, height: 2.5)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.20).opacity(0.45)))
                    // Soft hitch rail clamp bolt (map ranch cue)
                    let hitchRailClampBoltX = hitchPostBaseSoilX + 2
                    let hitchRailClampBoltY = hitchPostBaseSoilY - 7
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRailClampBoltX, y: hitchRailClampBoltY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.45, green: 0.43, blue: 0.40).opacity(0.8)))
                    // Soft hitch post peel strip (map ranch cue)
                    let hitchPostPeelStripX = hitchRailClampBoltX - 1
                    let hitchPostPeelStripY = hitchRailClampBoltY + 3
                    ctx.fill(Path(CGRect(x: hitchPostPeelStripX, y: hitchPostPeelStripY, width: 1.2, height: 4)), with: .color(Color(red: 0.58, green: 0.48, blue: 0.32).opacity(0.55)))
                    // Soft hitch ring wear polish (map ranch cue)
                    let hitchRingWearPolishX = hitchPostPeelStripX + 2
                    let hitchRingWearPolishY = hitchPostPeelStripY - 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchRingWearPolishX, y: hitchRingWearPolishY, width: 3, height: 3)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.7)), lineWidth: 0.9)
                    // Soft hitch leather strap loop (map ranch cue)
                    let hitchLeatherStrapLoopX = hitchRingWearPolishX - 3
                    let hitchLeatherStrapLoopY = hitchRingWearPolishY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchLeatherStrapLoopX, y: hitchLeatherStrapLoopY, width: 4, height: 3)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.18).opacity(0.7)), lineWidth: 1.0)
                    // Soft hitch knot fray end (map ranch cue)
                    let hitchKnotFrayEndX = hitchLeatherStrapLoopX + 1
                    let hitchKnotFrayEndY = hitchLeatherStrapLoopY + 3
                    ctx.fill(Path(CGRect(x: hitchKnotFrayEndX, y: hitchKnotFrayEndY, width: 1.2, height: 3.5)), with: .color(Color(red: 0.48, green: 0.36, blue: 0.24).opacity(0.6)))
                    // Soft hitch rail grain split (map ranch cue)
                    let hitchRailGrainSplitX = hitchKnotFrayEndX - 2
                    let hitchRailGrainSplitY = hitchKnotFrayEndY - 5
                    ctx.fill(Path(CGRect(x: hitchRailGrainSplitX, y: hitchRailGrainSplitY, width: 0.9, height: 5)), with: .color(Color(red: 0.32, green: 0.24, blue: 0.14).opacity(0.45)))
                    // Soft hitch post top chamfer (map ranch cue)
                    let hitchPostTopChamferX = hitchRailGrainSplitX - 1
                    let hitchPostTopChamferY = hitchRailGrainSplitY - 3
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchPostTopChamferX, y: hitchPostTopChamferY, width: 3, height: 2)), with: .color(Color(red: 0.48, green: 0.38, blue: 0.24).opacity(0.6)))
                    // Soft hitch chain link glint (map ranch cue)
                    let hitchChainLinkGlintX = hitchPostTopChamferX + 3
                    let hitchChainLinkGlintY = hitchPostTopChamferY + 4
                    ctx.stroke(Path(ellipseIn: CGRect(x: hitchChainLinkGlintX, y: hitchChainLinkGlintY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.60, green: 0.60, blue: 0.58).opacity(0.75)), lineWidth: 0.9)
                    // Soft hitch saddle blanket fold (map ranch cue)
                    let hitchSaddleBlanketFoldX = hitchChainLinkGlintX - 4
                    let hitchSaddleBlanketFoldY = hitchChainLinkGlintY + 2
                    ctx.fill(Path(CGRect(x: hitchSaddleBlanketFoldX, y: hitchSaddleBlanketFoldY, width: 5, height: 2)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.28).opacity(0.65)))
                    // Soft hitch post knot scar (map ranch cue)
                    let hitchPostKnotScarX = hitchSaddleBlanketFoldX + 1
                    let hitchPostKnotScarY = hitchSaddleBlanketFoldY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchPostKnotScarX, y: hitchPostKnotScarY, width: 2.5, height: 2)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.18).opacity(0.55)))
                    // Soft hitch rail ferrule tip (map ranch cue)
                    let hitchRailFerruleTipX = hitchPostKnotScarX + 4
                    let hitchRailFerruleTipY = hitchPostKnotScarY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchRailFerruleTipX, y: hitchRailFerruleTipY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.48, green: 0.38, blue: 0.26).opacity(0.7)))
                    // Soft hitch strap buckle tongue (map ranch cue)
                    let hitchStrapBuckleTongueX = hitchRailFerruleTipX - 3
                    let hitchStrapBuckleTongueY = hitchRailFerruleTipY + 3
                    ctx.fill(Path(CGRect(x: hitchStrapBuckleTongueX, y: hitchStrapBuckleTongueY, width: 3, height: 1.2)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.75)))
                    // Soft hitch leather punch hole (map ranch cue)
                    let hitchLeatherPunchHoleX = hitchStrapBuckleTongueX + 1
                    let hitchLeatherPunchHoleY = hitchStrapBuckleTongueY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchLeatherPunchHoleX, y: hitchLeatherPunchHoleY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.30, green: 0.22, blue: 0.16).opacity(0.55)))
                    // Soft hitch lead rope fray (map ranch cue)
                    let hitchLeadRopeFrayX = hitchLeatherPunchHoleX - 3
                    let hitchLeadRopeFrayY = hitchLeatherPunchHoleY + 1
                    ctx.fill(Path(CGRect(x: hitchLeadRopeFrayX, y: hitchLeadRopeFrayY, width: 3.5, height: 1.1)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.30).opacity(0.6)))
                    // Soft hitch saddle blanket edge (map ranch cue)
                    let hitchSaddleBlanketEdgeX = hitchLeadRopeFrayX + 2
                    let hitchSaddleBlanketEdgeY = hitchLeadRopeFrayY + 3
                    ctx.fill(Path(CGRect(x: hitchSaddleBlanketEdgeX, y: hitchSaddleBlanketEdgeY, width: 4, height: 1.3)), with: .color(Color(red: 0.45, green: 0.28, blue: 0.22).opacity(0.65)))
                    // Soft hitch cinch ring wear (map ranch cue)
                    let hitchCinchRingWearX = hitchSaddleBlanketEdgeX - 2
                    let hitchCinchRingWearY = hitchSaddleBlanketEdgeY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchCinchRingWearX, y: hitchCinchRingWearY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.52, green: 0.50, blue: 0.46).opacity(0.7)))
                    // Soft hitch bit ring shine (map ranch cue)
                    let hitchBitRingShineX = hitchCinchRingWearX + 3
                    let hitchBitRingShineY = hitchCinchRingWearY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchBitRingShineX, y: hitchBitRingShineY, width: 2, height: 2)), with: .color(Color(red: 0.68, green: 0.70, blue: 0.72).opacity(0.7)))
                    // Soft hitch stirrup iron glint (map ranch cue)
                    let hitchStirrupIronGlintX = hitchBitRingShineX - 2
                    let hitchStirrupIronGlintY = hitchBitRingShineY + 3
                    ctx.fill(Path(CGRect(x: hitchStirrupIronGlintX, y: hitchStirrupIronGlintY, width: 2.5, height: 1.2)), with: .color(Color(red: 0.60, green: 0.62, blue: 0.64).opacity(0.7)))
                    // Soft hitch reins knot bulge (map ranch cue)
                    let hitchReinsKnotBulgeX = hitchStirrupIronGlintX + 2
                    let hitchReinsKnotBulgeY = hitchStirrupIronGlintY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchReinsKnotBulgeX, y: hitchReinsKnotBulgeY, width: 2.2, height: 2)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.65)))
                    // Soft hitch curb chain link (map ranch cue)
                    let hitchCurbChainLinkX = hitchReinsKnotBulgeX - 3
                    let hitchCurbChainLinkY = hitchReinsKnotBulgeY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchCurbChainLinkX, y: hitchCurbChainLinkY, width: 2, height: 1.5)), with: .color(Color(red: 0.55, green: 0.56, blue: 0.58).opacity(0.7)))
                    // Soft hitch breastplate ring (map ranch cue)
                    let hitchBreastplateRingX = hitchCurbChainLinkX + 2
                    let hitchBreastplateRingY = hitchCurbChainLinkY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchBreastplateRingX, y: hitchBreastplateRingY, width: 2.3, height: 2.3)), with: .color(Color(red: 0.58, green: 0.56, blue: 0.52).opacity(0.7)))
                    // Soft hitch cantle stitch dot (map ranch cue)
                    let hitchCantleStitchDotX = hitchBreastplateRingX - 2
                    let hitchCantleStitchDotY = hitchBreastplateRingY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchCantleStitchDotX, y: hitchCantleStitchDotY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.28).opacity(0.6)))
                    // Soft hitch saddle skirt fold (map ranch cue)
                    let hitchSaddleSkirtFoldX = hitchCantleStitchDotX + 2
                    let hitchSaddleSkirtFoldY = hitchCantleStitchDotY + 2
                    ctx.fill(Path(CGRect(x: hitchSaddleSkirtFoldX, y: hitchSaddleSkirtFoldY, width: 3.5, height: 1.2)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.20).opacity(0.6)))
                    // Soft hitch stirrup tread wear (map ranch cue)
                    let hitchStirrupTreadWearX = hitchSaddleSkirtFoldX - 1
                    let hitchStirrupTreadWearY = hitchSaddleSkirtFoldY + 3
                    ctx.fill(Path(CGRect(x: hitchStirrupTreadWearX, y: hitchStirrupTreadWearY, width: 2.8, height: 1.1)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.46).opacity(0.65)))
                    // Soft hitch rein keeper loop (map ranch cue)
                    let hitchReinKeeperLoopX = hitchStirrupTreadWearX + 2
                    let hitchReinKeeperLoopY = hitchStirrupTreadWearY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchReinKeeperLoopX, y: hitchReinKeeperLoopY, width: 2.2, height: 2)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.24).opacity(0.65)))
                    // Soft hitch girth buckle pin (map ranch cue)
                    let hitchGirthBucklePinX = hitchReinKeeperLoopX - 2
                    let hitchGirthBucklePinY = hitchReinKeeperLoopY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchGirthBucklePinX, y: hitchGirthBucklePinY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.7)))
                    // Soft hitch bit ring wear (map ranch cue)
                    let hitchBitRingWearX = hitchGirthBucklePinX + 3
                    let hitchBitRingWearY = hitchGirthBucklePinY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: hitchBitRingWearX, y: hitchBitRingWearY, width: 2, height: 2)), with: .color(Color(red: 0.58, green: 0.55, blue: 0.50).opacity(0.65)))
                    // Soft hitch curb strap end (map ranch cue)
                    let hitchCurbStrapEndX = hitchBitRingWearX - 2
                    let hitchCurbStrapEndY = hitchBitRingWearY + 3
                    ctx.fill(Path(CGRect(x: hitchCurbStrapEndX, y: hitchCurbStrapEndY, width: 2.8, height: 1.1)), with: .color(Color(red: 0.38, green: 0.28, blue: 0.20).opacity(0.6)))
                    // Soft bridle hanging on hitch (map ranch cue)
                    let bridleX = hpx - 6
                    let bridleY = hpy - 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: bridleX, y: bridleY, width: 8, height: 10)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.18).opacity(0.75)), lineWidth: 1.5)
                    ctx.fill(Path(CGRect(x: bridleX + 3, y: bridleY + 9, width: 2, height: 6)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.18).opacity(0.7)))
                    // Soft saddle draped on paddock rail (map ranch cue)
                    let saddleX = mx - 10
                    let saddleY = my - 6
                    ctx.fill(Path(ellipseIn: CGRect(x: saddleX, y: saddleY, width: 16, height: 8)), with: .color(Color(red: 0.45, green: 0.28, blue: 0.18).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: saddleX + 4, y: saddleY - 3, width: 8, height: 5)), with: .color(Color(red: 0.42, green: 0.26, blue: 0.16).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: saddleX + 6, y: saddleY + 6, width: 2, height: 6)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.25).opacity(0.7)))
                    // Soft saddle horn wear ring (map ranch cue)
                    let saddleHornWearRingX = saddleX + 7
                    let saddleHornWearRingY = saddleY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: saddleHornWearRingX, y: saddleHornWearRingY, width: 2.2, height: 2)), with: .color(Color(red: 0.50, green: 0.35, blue: 0.22).opacity(0.7)))
                    // Soft salt lick by hitch (map ranch cue)
                    let saltLickX = hpx + 14
                    let saltLickY = hpy + 8
                    ctx.fill(Path(roundedRect: CGRect(x: saltLickX, y: saltLickY, width: 8, height: 6), cornerRadius: 1), with: .color(Color(red: 0.85, green: 0.82, blue: 0.72).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: saltLickX + 1, y: saltLickY + 6, width: 6, height: 3)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.24).opacity(0.7)))
                    // Soft mineral block crumbs under salt lick (map ranch cue)
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: saltLickX + CGFloat(i) * 3, y: saltLickY + 9, width: 2.5, height: 2)), with: .color(Color(red: 0.80, green: 0.78, blue: 0.68).opacity(0.6)))
                    }
                    // Soft horse blanket folded on rail (map ranch cue)
                    let blanketX = mx + 28
                    let blanketY = my - 4
                    ctx.fill(Path(roundedRect: CGRect(x: blanketX, y: blanketY, width: 18, height: 10), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.22, blue: 0.28).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: blanketX + 2, y: blanketY + 2, width: 14, height: 2)), with: .color(Color(red: 0.90, green: 0.85, blue: 0.70).opacity(0.55)))
                    // Soft grooming brush by blanket (map ranch cue)
                    let groomBrushX = blanketX + 20
                    let groomBrushY = blanketY + 4
                    ctx.fill(Path(CGRect(x: groomBrushX, y: groomBrushY, width: 8, height: 3)), with: .color(Color(red: 0.45, green: 0.32, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: groomBrushX + 2, y: groomBrushY - 3, width: 2, height: 4)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.8)))
                    ctx.fill(Path(ellipseIn: CGRect(x: mx + 2, y: my + 16, width: 34, height: 8)), with: .color(Color.black.opacity(0.15)))
                    // Soft clover patch under horse (map meadow detail)
                    for i in 0..<4 {
                        ctx.fill(Path(ellipseIn: CGRect(x: mx - 6 + CGFloat(i) * 12, y: my + 18, width: 7, height: 5)), with: .color(Color(red: 0.30, green: 0.52, blue: 0.26).opacity(0.55)))
                    }
                    // Soft dandelion puff in clover (map meadow detail)
                    let cloverDandelionX = mx + 8
                    let cloverDandelionY = my + 16
                    ctx.fill(Path(CGRect(x: cloverDandelionX + 1.5, y: cloverDandelionY + 2, width: 1.2, height: 6)), with: .color(Color(red: 0.40, green: 0.55, blue: 0.28).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverDandelionX, y: cloverDandelionY, width: 5, height: 4.5)), with: .color(Color(red: 0.92, green: 0.92, blue: 0.88).opacity(0.85)))
                    // Soft buttercup near clover patch (map meadow detail)
                    let cloverButtercupX = mx - 4
                    let cloverButtercupY = my + 17
                    ctx.fill(Path(CGRect(x: cloverButtercupX + 1.5, y: cloverButtercupY + 2, width: 1.2, height: 5)), with: .color(Color(red: 0.35, green: 0.52, blue: 0.26).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverButtercupX, y: cloverButtercupY, width: 5, height: 4)), with: .color(Color(red: 0.95, green: 0.82, blue: 0.20).opacity(0.85)))
                    // Soft oxeye daisy beside buttercup (map meadow detail)
                    let cloverOxeyeDaisyX = mx + 18
                    let cloverOxeyeDaisyY = my + 17
                    ctx.fill(Path(CGRect(x: cloverOxeyeDaisyX + 1.5, y: cloverOxeyeDaisyY + 2, width: 1.2, height: 5)), with: .color(Color(red: 0.35, green: 0.52, blue: 0.26).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverOxeyeDaisyX, y: cloverOxeyeDaisyY, width: 5.5, height: 4.5)), with: .color(Color(red: 0.95, green: 0.95, blue: 0.92).opacity(0.88)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverOxeyeDaisyX + 1.5, y: cloverOxeyeDaisyY + 1.2, width: 2.5, height: 2.2)), with: .color(Color(red: 0.92, green: 0.72, blue: 0.15).opacity(0.9)))
                    // Soft meadow thistle near daisy (map meadow detail)
                    let cloverMeadowThistleX = mx + 28
                    let cloverMeadowThistleY = my + 16
                    ctx.fill(Path(CGRect(x: cloverMeadowThistleX + 1.5, y: cloverMeadowThistleY + 1, width: 1.2, height: 7)), with: .color(Color(red: 0.40, green: 0.55, blue: 0.30).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverMeadowThistleX, y: cloverMeadowThistleY, width: 4.5, height: 4)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.65).opacity(0.8)))
                    // Soft queen anne lace near thistle (map meadow detail)
                    let cloverQueenAnneLaceX = mx + 34
                    let cloverQueenAnneLaceY = my + 15
                    ctx.fill(Path(CGRect(x: cloverQueenAnneLaceX + 1.5, y: cloverQueenAnneLaceY + 2, width: 1, height: 6)), with: .color(Color(red: 0.38, green: 0.52, blue: 0.28).opacity(0.65)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverQueenAnneLaceX, y: cloverQueenAnneLaceY, width: 5, height: 4)), with: .color(Color(red: 0.95, green: 0.95, blue: 0.93).opacity(0.8)))
                    // Soft chicory bloom by queen anne (map meadow detail)
                    let cloverChicoryBloomX = mx - 10
                    let cloverChicoryBloomY = my + 15
                    ctx.fill(Path(CGRect(x: cloverChicoryBloomX + 1.5, y: cloverChicoryBloomY + 2, width: 1.1, height: 6)), with: .color(Color(red: 0.36, green: 0.50, blue: 0.28).opacity(0.65)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverChicoryBloomX, y: cloverChicoryBloomY, width: 4.5, height: 4)), with: .color(Color(red: 0.45, green: 0.55, blue: 0.85).opacity(0.8)))
                    // Soft red clover puff near chicory (map meadow detail)
                    let cloverRedPuffX = mx + 2
                    let cloverRedPuffY = my + 19
                    ctx.fill(Path(CGRect(x: cloverRedPuffX + 1.2, y: cloverRedPuffY + 2, width: 1, height: 4)), with: .color(Color(red: 0.34, green: 0.48, blue: 0.26).opacity(0.65)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverRedPuffX, y: cloverRedPuffY, width: 4, height: 3.5)), with: .color(Color(red: 0.78, green: 0.28, blue: 0.35).opacity(0.8)))
                    // Soft plantain leaf flat by clover (map meadow detail)
                    let cloverPlantainLeafX = mx + 12
                    let cloverPlantainLeafY = my + 20
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverPlantainLeafX, y: cloverPlantainLeafY, width: 6, height: 3)), with: .color(Color(red: 0.32, green: 0.48, blue: 0.26).opacity(0.55)))
                    // Soft chickweed sprig near plantain (map meadow detail)
                    let cloverChickweedX = mx + 18
                    let cloverChickweedY = my + 18
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverChickweedX, y: cloverChickweedY, width: 3, height: 3)), with: .color(Color(red: 0.88, green: 0.92, blue: 0.86).opacity(0.7)))
                    // Soft buttercup bloom near chickweed (map meadow detail)
                    let meadowButtercupNearChickweedX = mx + 22
                    let meadowButtercupNearChickweedY = my + 16
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowButtercupNearChickweedX, y: meadowButtercupNearChickweedY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.92, green: 0.78, blue: 0.22).opacity(0.8)))
                    // Soft daisy petal ring near buttercup (map meadow detail)
                    let cloverDaisyRingX = mx + 26
                    let cloverDaisyRingY = my + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverDaisyRingX, y: cloverDaisyRingY, width: 4, height: 4)), with: .color(Color(red: 0.95, green: 0.94, blue: 0.90).opacity(0.75)))
                    ctx.fill(Path(ellipseIn: CGRect(x: cloverDaisyRingX + 1.2, y: cloverDaisyRingY + 1.2, width: 1.6, height: 1.6)), with: .color(Color(red: 0.90, green: 0.72, blue: 0.20).opacity(0.85)))
                    // Soft violet cluster near daisy (map meadow detail)
                    let meadowVioletClusterX = mx + 30
                    let meadowVioletClusterY = my + 17
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowVioletClusterX, y: meadowVioletClusterY, width: 3, height: 2.5)), with: .color(Color(red: 0.55, green: 0.35, blue: 0.65).opacity(0.7)))
                    // Soft queen anne lace puff (map meadow detail)
                    let meadowQueenAnneLaceX = mx + 28
                    let meadowQueenAnneLaceY = my + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowQueenAnneLaceX, y: meadowQueenAnneLaceY, width: 4, height: 3)), with: .color(Color(red: 0.94, green: 0.93, blue: 0.90).opacity(0.7)))
                    // Soft bluebell stem pair (map meadow detail)
                    let meadowBluebellStemPairX = mx + 24
                    let meadowBluebellStemPairY = my + 15
                    ctx.fill(Path(CGRect(x: meadowBluebellStemPairX, y: meadowBluebellStemPairY, width: 1, height: 5)), with: .color(Color(red: 0.32, green: 0.48, blue: 0.28).opacity(0.6)))
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowBluebellStemPairX - 1, y: meadowBluebellStemPairY - 2, width: 3, height: 2.5)), with: .color(Color(red: 0.42, green: 0.48, blue: 0.78).opacity(0.75)))
                    // Soft thistle burr tip (map meadow detail)
                    let meadowThistleBurrTipX = mx + 20
                    let meadowThistleBurrTipY = my + 13
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowThistleBurrTipX, y: meadowThistleBurrTipY, width: 3, height: 3)), with: .color(Color(red: 0.58, green: 0.42, blue: 0.62).opacity(0.7)))
                    // Soft yarrow flat flower head (map meadow detail)
                    let meadowYarrowFlatHeadX = mx + 16
                    let meadowYarrowFlatHeadY = my + 15
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowYarrowFlatHeadX, y: meadowYarrowFlatHeadY, width: 4, height: 2.5)), with: .color(Color(red: 0.92, green: 0.90, blue: 0.82).opacity(0.7)))
                    // Soft chicory stem nub (map meadow detail)
                    let meadowChicoryStemNubX = mx + 14
                    let meadowChicoryStemNubY = my + 12
                    ctx.fill(Path(CGRect(x: meadowChicoryStemNubX, y: meadowChicoryStemNubY, width: 1, height: 4)), with: .color(Color(red: 0.34, green: 0.48, blue: 0.28).opacity(0.6)))
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowChicoryStemNubX - 1, y: meadowChicoryStemNubY - 2, width: 3, height: 2.5)), with: .color(Color(red: 0.45, green: 0.55, blue: 0.82).opacity(0.75)))
                    // Soft goldenrod plume tip (map meadow detail)
                    let meadowGoldenrodPlumeTipX = mx + 10
                    let meadowGoldenrodPlumeTipY = my + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowGoldenrodPlumeTipX, y: meadowGoldenrodPlumeTipY, width: 3, height: 5)), with: .color(Color(red: 0.88, green: 0.72, blue: 0.22).opacity(0.7)))
                    // Soft queen anne lace head (map meadow detail)
                    let meadowQueenAnneLaceHeadX = mx + 18
                    let meadowQueenAnneLaceHeadY = my + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowQueenAnneLaceHeadX, y: meadowQueenAnneLaceHeadY, width: 4, height: 3.5)), with: .color(Color(red: 0.94, green: 0.94, blue: 0.90).opacity(0.75)))
                    // Soft yarrow umbel cluster (map meadow detail)
                    let meadowYarrowUmbelClusterX = mx + 6
                    let meadowYarrowUmbelClusterY = my + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowYarrowUmbelClusterX, y: meadowYarrowUmbelClusterY, width: 3.5, height: 3)), with: .color(Color(red: 0.90, green: 0.86, blue: 0.55).opacity(0.7)))
                    // Soft clover leaf trio (map meadow detail)
                    let meadowCloverLeafTrioX = mx + 22
                    let meadowCloverLeafTrioY = my + 16
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowCloverLeafTrioX, y: meadowCloverLeafTrioY, width: 4, height: 3)), with: .color(Color(red: 0.30, green: 0.55, blue: 0.32).opacity(0.7)))
                    // Soft daisy petal fan (map meadow detail)
                    let meadowDaisyPetalFanX = mx + 2
                    let meadowDaisyPetalFanY = my + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowDaisyPetalFanX, y: meadowDaisyPetalFanY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.95, green: 0.95, blue: 0.90).opacity(0.75)))
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowDaisyPetalFanX + 1, y: meadowDaisyPetalFanY + 1, width: 1.5, height: 1.5)), with: .color(Color(red: 0.90, green: 0.75, blue: 0.20).opacity(0.8)))
                    // Soft thistle seed puff (map meadow detail)
                    let meadowThistleSeedPuffX = mx + 26
                    let meadowThistleSeedPuffY = my + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowThistleSeedPuffX, y: meadowThistleSeedPuffY, width: 3, height: 3)), with: .color(Color(red: 0.70, green: 0.55, blue: 0.75).opacity(0.65)))
                    // Soft vetch tendril curl (map meadow detail)
                    let meadowVetchTendrilCurlX = mx + 12
                    let meadowVetchTendrilCurlY = my + 18
                    ctx.stroke(Path(ellipseIn: CGRect(x: meadowVetchTendrilCurlX, y: meadowVetchTendrilCurlY, width: 4, height: 3)), with: .color(Color(red: 0.32, green: 0.50, blue: 0.28).opacity(0.6)), lineWidth: 0.8)
                    // Soft buttercup stem nub (map meadow detail)
                    let meadowButtercupStemNubX = mx + 16
                    let meadowButtercupStemNubY = my + 15
                    ctx.fill(Path(CGRect(x: meadowButtercupStemNubX, y: meadowButtercupStemNubY, width: 1, height: 3.5)), with: .color(Color(red: 0.34, green: 0.48, blue: 0.28).opacity(0.6)))
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowButtercupStemNubX - 1, y: meadowButtercupStemNubY - 2, width: 3, height: 2.5)), with: .color(Color(red: 0.92, green: 0.78, blue: 0.18).opacity(0.75)))
                    // Soft aster bloom nub (map meadow detail)
                    let meadowAsterBloomNubX = mx + 8
                    let meadowAsterBloomNubY = my + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowAsterBloomNubX, y: meadowAsterBloomNubY, width: 3, height: 3)), with: .color(Color(red: 0.55, green: 0.45, blue: 0.75).opacity(0.7)))
                    // Soft clover seed pod (map meadow detail)
                    let meadowCloverSeedPodX = mx + 20
                    let meadowCloverSeedPodY = my + 13
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowCloverSeedPodX, y: meadowCloverSeedPodY, width: 2.5, height: 2)), with: .color(Color(red: 0.40, green: 0.55, blue: 0.32).opacity(0.65)))
                    // Soft fireweed spike tip (map meadow detail)
                    let meadowFireweedSpikeX = mx + 4
                    let meadowFireweedSpikeY = my + 5
                    ctx.fill(Path(CGRect(x: meadowFireweedSpikeX, y: meadowFireweedSpikeY, width: 1.2, height: 6)), with: .color(Color(red: 0.70, green: 0.30, blue: 0.45).opacity(0.65)))
                    // Soft buttercup leaf fan (map meadow detail)
                    let meadowButtercupLeafFanX = mx + 14
                    let meadowButtercupLeafFanY = my + 17
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowButtercupLeafFanX, y: meadowButtercupLeafFanY, width: 3.5, height: 2.5)), with: .color(Color(red: 0.32, green: 0.52, blue: 0.28).opacity(0.6)))
                    // Soft clover petal dot (map meadow detail)
                    let meadowCloverPetalDotX = mx + 10
                    let meadowCloverPetalDotY = my + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowCloverPetalDotX, y: meadowCloverPetalDotY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.35, green: 0.58, blue: 0.32).opacity(0.65)))
                    // Soft daisy disk center (map meadow detail)
                    let meadowDaisyDiskCenterX = mx + 18
                    let meadowDaisyDiskCenterY = my + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowDaisyDiskCenterX, y: meadowDaisyDiskCenterY, width: 2, height: 2)), with: .color(Color(red: 0.92, green: 0.78, blue: 0.25).opacity(0.7)))
                    // Soft yarrow umbel tip (map meadow detail)
                    let meadowYarrowUmbelTipX = mx + 6
                    let meadowYarrowUmbelTipY = my + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowYarrowUmbelTipX, y: meadowYarrowUmbelTipY, width: 3, height: 2.2)), with: .color(Color(red: 0.90, green: 0.88, blue: 0.72).opacity(0.6)))
                    // Soft aster floret tip (map meadow detail)
                    let meadowAsterFloretTipX = mx + 16
                    let meadowAsterFloretTipY = my + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowAsterFloretTipX, y: meadowAsterFloretTipY, width: 2.4, height: 2.4)), with: .color(Color(red: 0.55, green: 0.40, blue: 0.70).opacity(0.55)))
                    // Soft thistle seed fluff (map meadow detail)
                    let meadowThistleSeedFluffX = mx + 8
                    let meadowThistleSeedFluffY = my + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowThistleSeedFluffX, y: meadowThistleSeedFluffY, width: 3, height: 2.5)), with: .color(Color(red: 0.85, green: 0.82, blue: 0.78).opacity(0.5)))
                    // Soft clover stem bend (map meadow detail)
                    let meadowCloverStemBendX = mx + 12
                    let meadowCloverStemBendY = my + 15
                    ctx.fill(Path(CGRect(x: meadowCloverStemBendX, y: meadowCloverStemBendY, width: 1.2, height: 4)), with: .color(Color(red: 0.30, green: 0.50, blue: 0.28).opacity(0.6)))
                    // Soft goldenrod spike (map meadow detail)
                    let meadowGoldenrodSpikeX = mx + 4
                    let meadowGoldenrodSpikeY = my + 8
                    ctx.fill(Path(CGRect(x: meadowGoldenrodSpikeX, y: meadowGoldenrodSpikeY, width: 1.3, height: 5.5)), with: .color(Color(red: 0.88, green: 0.72, blue: 0.20).opacity(0.65)))
                    // Soft cornflower disk (map meadow detail)
                    let meadowCornflowerDiskX = mx + 14
                    let meadowCornflowerDiskY = my + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowCornflowerDiskX, y: meadowCornflowerDiskY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.35, green: 0.45, blue: 0.75).opacity(0.6)))
                    // Soft poppy petal edge (map meadow detail)
                    let meadowPoppyPetalEdgeX = mx + 9
                    let meadowPoppyPetalEdgeY = my + 11
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowPoppyPetalEdgeX, y: meadowPoppyPetalEdgeY, width: 2.8, height: 2)), with: .color(Color(red: 0.78, green: 0.22, blue: 0.25).opacity(0.55)))
                    // Soft bluebell cup (map meadow detail)
                    let meadowBluebellCupX = mx + 6
                    let meadowBluebellCupY = my + 7
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowBluebellCupX, y: meadowBluebellCupY, width: 2.2, height: 2.8)), with: .color(Color(red: 0.40, green: 0.45, blue: 0.78).opacity(0.55)))
                    // Soft dandelion puff (map meadow detail)
                    let meadowDandelionPuffX = mx + 16
                    let meadowDandelionPuffY = my + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowDandelionPuffX, y: meadowDandelionPuffY, width: 3, height: 3)), with: .color(Color(red: 0.92, green: 0.90, blue: 0.82).opacity(0.55)))
                    // Soft iris petal tip (map meadow detail)
                    let meadowIrisPetalTipX = mx + 7
                    let meadowIrisPetalTipY = my + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: meadowIrisPetalTipX, y: meadowIrisPetalTipY, width: 2.5, height: 2.2)), with: .color(Color(red: 0.45, green: 0.35, blue: 0.65).opacity(0.55)))
                    // Soft foxglove spike (map meadow detail)
                    let meadowFoxgloveSpikeX = mx + 18
                    let meadowFoxgloveSpikeY = my + 6
                    ctx.fill(Path(CGRect(x: meadowFoxgloveSpikeX, y: meadowFoxgloveSpikeY, width: 1.3, height: 5.5)), with: .color(Color(red: 0.75, green: 0.40, blue: 0.55).opacity(0.6)))
                    // Soft meadow clover leaf vein (map meadow detail)
                    let meadowCloverLeafVeinX = mx + 10
                    let meadowCloverLeafVeinY = my + 16
                    ctx.fill(Path(CGRect(x: meadowCloverLeafVeinX, y: meadowCloverLeafVeinY, width: 2.4, height: 1)), with: .color(Color(red: 0.30, green: 0.48, blue: 0.28).opacity(0.55)))
                    // Soft manure pile edge of paddock (map ranch cue)
                    let manurePileX = mx + 48
                    let manurePileY = my + 20
                    ctx.fill(Path(ellipseIn: CGRect(x: manurePileX, y: manurePileY, width: 16, height: 8)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.20).opacity(0.55)))
                    ctx.fill(Path(ellipseIn: CGRect(x: manurePileX + 2, y: manurePileY - 2, width: 10, height: 5)), with: .color(Color(red: 0.38, green: 0.30, blue: 0.18).opacity(0.45)))
                    // Soft pitchfork stuck in manure pile (map ranch cue)
                    let manureForkX = manurePileX + 10
                    let manureForkY = manurePileY - 14
                    ctx.fill(Path(CGRect(x: manureForkX, y: manureForkY, width: 2, height: 16)), with: .color(Color(red: 0.40, green: 0.30, blue: 0.20).opacity(0.85)))
                    for i in 0..<3 {
                        ctx.fill(Path(CGRect(x: manureForkX - 3 + CGFloat(i) * 3, y: manureForkY - 1, width: 1.5, height: 8)), with: .color(Color(red: 0.50, green: 0.50, blue: 0.52).opacity(0.85)))
                    }
                    // Soft rabbit in clover (map wildlife cue)
                    let rbx2 = mx + 40
                    let rby2 = my + 14
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx2, y: rby2, width: 9, height: 6)), with: .color(Color(red: 0.82, green: 0.78, blue: 0.72).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx2 + 6, y: rby2 - 1, width: 5, height: 4)), with: .color(Color(red: 0.82, green: 0.78, blue: 0.72).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx2 + 7, y: rby2 - 5, width: 2.5, height: 5)), with: .color(Color(red: 0.80, green: 0.76, blue: 0.70).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: rbx2 + 9.5, y: rby2 - 5, width: 2.5, height: 5)), with: .color(Color(red: 0.80, green: 0.76, blue: 0.70).opacity(0.85)))
                    // Soft sheep in paddock corner (map livestock cue)
                    let sheepX = mx - 22
                    let sheepY = my + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: sheepX, y: sheepY, width: 14, height: 9)), with: .color(Color(red: 0.92, green: 0.90, blue: 0.86).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: sheepX + 10, y: sheepY + 1, width: 7, height: 6)), with: .color(Color(red: 0.88, green: 0.86, blue: 0.82).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: sheepX + 2, y: sheepY + 8, width: 2.5, height: 5)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.35).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: sheepX + 8, y: sheepY + 8, width: 2.5, height: 5)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.35).opacity(0.7)))
                    // Soft goat near sheep (map livestock cue)
                    let goatX = mx - 38
                    let goatY = my + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: goatX, y: goatY, width: 12, height: 8)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.58).opacity(0.9)))
                    ctx.fill(Path(ellipseIn: CGRect(x: goatX + 9, y: goatY, width: 6, height: 5)), with: .color(Color(red: 0.68, green: 0.64, blue: 0.54).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: goatX + 12, y: goatY - 4, width: 1.5, height: 5)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.8)))
                    ctx.fill(Path(CGRect(x: goatX + 2, y: goatY + 7, width: 2, height: 5)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.35).opacity(0.7)))
                    ctx.fill(Path(CGRect(x: goatX + 7, y: goatY + 7, width: 2, height: 5)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.35).opacity(0.7)))
                    // Soft goat bell on collar (map livestock cue)
                    let goatBellX = goatX + 11
                    let goatBellY = goatY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: goatBellX, y: goatBellY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.75, green: 0.62, blue: 0.25).opacity(0.9)))
                    ctx.fill(Path(CGRect(x: goatBellX + 1.2, y: goatBellY + 3, width: 1, height: 2)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.75)))
                    // Soft goat collar strap under bell (map livestock cue)
                    let goatCollarStrapX = goatX + 8
                    let goatCollarStrapY = goatY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: goatCollarStrapX, y: goatCollarStrapY, width: 7, height: 4)), with: .color(Color(red: 0.35, green: 0.28, blue: 0.20).opacity(0.75)), lineWidth: 1.2)
                    // Soft goat ear tag on left ear (map livestock cue)
                    let goatEarTagX = goatX + 10
                    let goatEarTagY = goatY - 2
                    ctx.fill(Path(roundedRect: CGRect(x: goatEarTagX, y: goatEarTagY, width: 3, height: 2.5), cornerRadius: 0.5), with: .color(Color(red: 0.85, green: 0.35, blue: 0.20).opacity(0.9)))
                    // Soft goat beard tuft under chin (map livestock cue)
                    let goatBeardTuftX = goatX + 12
                    let goatBeardTuftY = goatY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: goatBeardTuftX, y: goatBeardTuftY, width: 2.5, height: 4)), with: .color(Color(red: 0.78, green: 0.74, blue: 0.66).opacity(0.85)))
                    // Soft goat horn nubs on crown (map livestock cue)
                    let goatHornNubX = goatX + 10
                    let goatHornNubY = goatY - 3
                    ctx.fill(Path(CGRect(x: goatHornNubX, y: goatHornNubY, width: 1.4, height: 3)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.40).opacity(0.85)))
                    ctx.fill(Path(CGRect(x: goatHornNubX + 3, y: goatHornNubY, width: 1.4, height: 3)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.40).opacity(0.85)))
                    // Soft goat eye glint dot (map livestock cue)
                    let goatEyeGlintX = goatX + 13
                    let goatEyeGlintY = goatY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: goatEyeGlintX, y: goatEyeGlintY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.12, green: 0.10, blue: 0.08).opacity(0.9)))
                    // Soft goat tail flick tip (map livestock cue)
                    let goatTailFlickX = goatX - 2
                    let goatTailFlickY = goatY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatTailFlickX, y: goatTailFlickY, width: 3, height: 2)), with: .color(Color(red: 0.68, green: 0.64, blue: 0.54).opacity(0.85)))
                    // Soft goat hoof print near feet (map livestock cue)
                    let goatHoofPrintX = goatX + 4
                    let goatHoofPrintY = goatY + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHoofPrintX, y: goatHoofPrintY, width: 2.5, height: 1.8)), with: .color(Color(red: 0.35, green: 0.28, blue: 0.20).opacity(0.45)))
                    // Soft goat chin beard flick (map livestock cue)
                    let goatChinBeardFlickX = goatX + 11
                    let goatChinBeardFlickY = goatY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: goatChinBeardFlickX, y: goatChinBeardFlickY, width: 2, height: 3)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.58).opacity(0.75)))
                    // Soft goat ear tip highlight (map livestock cue)
                    let goatEarTipX = goatX + 8
                    let goatEarTipY = goatY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatEarTipX, y: goatEarTipY, width: 2.5, height: 2)), with: .color(Color(red: 0.78, green: 0.72, blue: 0.60).opacity(0.7)))
                    // Soft goat nose freckle dots (map livestock cue)
                    let goatNoseFreckleX = goatX + 14
                    let goatNoseFreckleY = goatY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: goatNoseFreckleX, y: goatNoseFreckleY, width: 1.4, height: 1.4)), with: .color(Color(red: 0.45, green: 0.38, blue: 0.30).opacity(0.7)))
                    // Soft goat collar bell glint (map livestock cue)
                    let goatCollarBellGlintX = goatX + 9
                    let goatCollarBellGlintY = goatY + 7
                    ctx.fill(Path(ellipseIn: CGRect(x: goatCollarBellGlintX, y: goatCollarBellGlintY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.28).opacity(0.8)))
                    // Soft goat flank stripe patch (map livestock cue)
                    let goatFlankStripePatchX = goatX + 2
                    let goatFlankStripePatchY = goatY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: goatFlankStripePatchX, y: goatFlankStripePatchY, width: 5, height: 2)), with: .color(Color(red: 0.62, green: 0.56, blue: 0.46).opacity(0.55)))
                    // Soft goat knee joint bump (map livestock cue)
                    let goatKneeJointBumpX = goatX + 5
                    let goatKneeJointBumpY = goatY + 9
                    ctx.fill(Path(ellipseIn: CGRect(x: goatKneeJointBumpX, y: goatKneeJointBumpY, width: 2.2, height: 2)), with: .color(Color(red: 0.58, green: 0.52, blue: 0.42).opacity(0.65)))
                    // Soft goat hip bone highlight (map livestock cue)
                    let goatHipBoneHighlightX = goatX + 1
                    let goatHipBoneHighlightY = goatY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHipBoneHighlightX, y: goatHipBoneHighlightY, width: 3, height: 2)), with: .color(Color(red: 0.74, green: 0.68, blue: 0.56).opacity(0.55)))
                    // Soft goat ankle shadow ring (map livestock cue)
                    let goatAnkleShadowRingX = goatX + 6
                    let goatAnkleShadowRingY = goatY + 11
                    ctx.stroke(Path(ellipseIn: CGRect(x: goatAnkleShadowRingX, y: goatAnkleShadowRingY, width: 3, height: 1.8)), with: .color(Color(red: 0.25, green: 0.20, blue: 0.14).opacity(0.4)), lineWidth: 0.8)
                    // Soft goat shoulder blade ridge (map livestock cue)
                    let goatShoulderBladeRidgeX = goatX + 3
                    let goatShoulderBladeRidgeY = goatY
                    ctx.fill(Path(ellipseIn: CGRect(x: goatShoulderBladeRidgeX, y: goatShoulderBladeRidgeY, width: 4, height: 2)), with: .color(Color(red: 0.70, green: 0.64, blue: 0.52).opacity(0.5)))
                    // Soft goat belly fluff curl (map livestock cue)
                    let goatBellyFluffCurlX = goatX + 4
                    let goatBellyFluffCurlY = goatY + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: goatBellyFluffCurlX, y: goatBellyFluffCurlY, width: 5, height: 2.5)), with: .color(Color(red: 0.78, green: 0.74, blue: 0.62).opacity(0.45)))
                    // Soft goat ear notch mark (map livestock cue)
                    let goatEarNotchMarkX = goatX + 1
                    let goatEarNotchMarkY = goatY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatEarNotchMarkX, y: goatEarNotchMarkY, width: 2, height: 1.5)), with: .color(Color(red: 0.55, green: 0.42, blue: 0.35).opacity(0.6)))
                    // Soft goat hoof print smudge (map livestock cue)
                    let goatHoofPrintSmudgeX = goatX + 7
                    let goatHoofPrintSmudgeY = goatY + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHoofPrintSmudgeX, y: goatHoofPrintSmudgeY, width: 2.5, height: 1.8)), with: .color(Color(red: 0.32, green: 0.26, blue: 0.18).opacity(0.45)))
                    // Soft goat whisker tuft flick (map livestock cue)
                    let goatWhiskerTuftFlickX = goatX - 1
                    let goatWhiskerTuftFlickY = goatY + 3
                    ctx.fill(Path(CGRect(x: goatWhiskerTuftFlickX, y: goatWhiskerTuftFlickY, width: 2.5, height: 0.9)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.58).opacity(0.55)))
                    // Soft goat tail switch flick (map livestock cue)
                    let goatTailSwitchFlickX = goatX + 10
                    let goatTailSwitchFlickY = goatY + 2
                    ctx.fill(Path(CGRect(x: goatTailSwitchFlickX, y: goatTailSwitchFlickY, width: 1.2, height: 4)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.38).opacity(0.6)))
                    // Soft goat knee cap bump (map livestock cue)
                    let goatKneeCapBumpX = goatX + 5
                    let goatKneeCapBumpY = goatY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: goatKneeCapBumpX, y: goatKneeCapBumpY, width: 2.5, height: 2)), with: .color(Color(red: 0.62, green: 0.56, blue: 0.46).opacity(0.55)))
                    // Soft goat hip bone ridge (map livestock cue)
                    let goatHipBoneRidgeX = goatX + 8
                    let goatHipBoneRidgeY = goatY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHipBoneRidgeX, y: goatHipBoneRidgeY, width: 3.5, height: 2)), with: .color(Color(red: 0.68, green: 0.62, blue: 0.50).opacity(0.5)))
                    // Soft goat chin whisker dot (map livestock cue)
                    let goatChinWhiskerDotX = goatX
                    let goatChinWhiskerDotY = goatY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: goatChinWhiskerDotX, y: goatChinWhiskerDotY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.70, green: 0.66, blue: 0.56).opacity(0.6)))
                    // Soft goat horn base ring (map livestock cue)
                    let goatHornBaseRingX = goatX + 2
                    let goatHornBaseRingY = goatY - 3
                    ctx.stroke(Path(ellipseIn: CGRect(x: goatHornBaseRingX, y: goatHornBaseRingY, width: 2.5, height: 2)), with: .color(Color(red: 0.50, green: 0.42, blue: 0.32).opacity(0.6)), lineWidth: 0.8)
                    // Soft goat spine ridge line (map livestock cue)
                    let goatSpineRidgeLineX = goatX + 4
                    let goatSpineRidgeLineY = goatY - 1
                    ctx.fill(Path(CGRect(x: goatSpineRidgeLineX, y: goatSpineRidgeLineY, width: 5, height: 1)), with: .color(Color(red: 0.62, green: 0.56, blue: 0.46).opacity(0.5)))
                    // Soft goat ear inner pink (map livestock cue)
                    let goatEarInnerPinkX = goatX + 1
                    let goatEarInnerPinkY = goatY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: goatEarInnerPinkX, y: goatEarInnerPinkY, width: 2, height: 1.5)), with: .color(Color(red: 0.85, green: 0.55, blue: 0.55).opacity(0.5)))
                    // Soft goat hoof dew claw (map livestock cue)
                    let goatHoofDewClawX = goatX + 6
                    let goatHoofDewClawY = goatY + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHoofDewClawX, y: goatHoofDewClawY, width: 1.6, height: 1.4)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.26).opacity(0.7)))
                    // Soft goat beard tuft tip (map livestock cue)
                    let goatBeardTuftTipX = goatX + 2
                    let goatBeardTuftTipY = goatY + 4
                    ctx.fill(Path(CGRect(x: goatBeardTuftTipX, y: goatBeardTuftTipY, width: 1.4, height: 3)), with: .color(Color(red: 0.70, green: 0.66, blue: 0.58).opacity(0.55)))
                    // Soft goat bell clapper dot (map livestock cue)
                    let goatBellClapperDotX = goatX + 5
                    let goatBellClapperDotY = goatY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatBellClapperDotX, y: goatBellClapperDotY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.72, green: 0.58, blue: 0.22).opacity(0.7)))
                    // Soft goat horn ridge ring (map livestock cue)
                    let goatHornRidgeRingX = goatX
                    let goatHornRidgeRingY = goatY - 3
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHornRidgeRingX, y: goatHornRidgeRingY, width: 2.2, height: 1.6)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.40).opacity(0.6)))
                    // Soft goat tail switch tip (map livestock cue)
                    let goatTailSwitchTipX = goatX + 10
                    let goatTailSwitchTipY = goatY + 3
                    ctx.fill(Path(CGRect(x: goatTailSwitchTipX, y: goatTailSwitchTipY, width: 1.3, height: 3.5)), with: .color(Color(red: 0.58, green: 0.52, blue: 0.44).opacity(0.55)))
                    // Soft goat collar buckle pin (map livestock cue)
                    let goatCollarBucklePinX = goatX + 3
                    let goatCollarBucklePinY = goatY + 1
                    ctx.fill(Path(ellipseIn: CGRect(x: goatCollarBucklePinX, y: goatCollarBucklePinY, width: 1.8, height: 1.5)), with: .color(Color(red: 0.55, green: 0.52, blue: 0.48).opacity(0.7)))
                    // Soft goat hoof print mark (map livestock cue)
                    let goatHoofPrintMarkX = goatX + 7
                    let goatHoofPrintMarkY = goatY + 12
                    ctx.fill(Path(ellipseIn: CGRect(x: goatHoofPrintMarkX, y: goatHoofPrintMarkY, width: 2.2, height: 1.6)), with: .color(Color(red: 0.38, green: 0.30, blue: 0.22).opacity(0.55)))
                    // Soft goat ear tag hole (map livestock cue)
                    let goatEarTagHoleX = goatX + 1
                    let goatEarTagHoleY = goatY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatEarTagHoleX, y: goatEarTagHoleY, width: 1.5, height: 1.5)), with: .color(Color(red: 0.75, green: 0.35, blue: 0.30).opacity(0.6)))
                    // Soft goat bell strap hole (map livestock cue)
                    let goatBellStrapHoleX = goatX + 4
                    let goatBellStrapHoleY = goatY + 3
                    ctx.fill(Path(ellipseIn: CGRect(x: goatBellStrapHoleX, y: goatBellStrapHoleY, width: 1.6, height: 1.4)), with: .color(Color(red: 0.40, green: 0.32, blue: 0.26).opacity(0.55)))
                    // Soft goat nose whisker dot (map livestock cue)
                    let goatNoseWhiskerDotX = goatX - 1
                    let goatNoseWhiskerDotY = goatY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: goatNoseWhiskerDotX, y: goatNoseWhiskerDotY, width: 1.4, height: 1.4)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.42).opacity(0.55)))
                    // Soft goat hoof crack line (map livestock cue)
                    let goatHoofCrackLineX = goatX + 6
                    let goatHoofCrackLineY = goatY + 11
                    ctx.fill(Path(CGRect(x: goatHoofCrackLineX, y: goatHoofCrackLineY, width: 1, height: 2.5)), with: .color(Color(red: 0.32, green: 0.26, blue: 0.20).opacity(0.55)))
                    // Soft goat beard curl tip (map livestock cue)
                    let goatBeardCurlTipX = goatX + 2
                    let goatBeardCurlTipY = goatY + 5
                    ctx.fill(Path(CGRect(x: goatBeardCurlTipX, y: goatBeardCurlTipY, width: 1.3, height: 3)), with: .color(Color(red: 0.68, green: 0.64, blue: 0.56).opacity(0.55)))
                    // Soft goat ear fold line (map livestock cue)
                    let goatEarFoldLineX = goatX
                    let goatEarFoldLineY = goatY - 1
                    ctx.fill(Path(CGRect(x: goatEarFoldLineX, y: goatEarFoldLineY, width: 2.5, height: 1)), with: .color(Color(red: 0.60, green: 0.54, blue: 0.46).opacity(0.5)))
                    // Soft goat tail tuft tip (map livestock cue)
                    let goatTailTuftTipX = goatX + 8
                    let goatTailTuftTipY = goatY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: goatTailTuftTipX, y: goatTailTuftTipY, width: 2.2, height: 1.8)), with: .color(Color(red: 0.72, green: 0.68, blue: 0.58).opacity(0.55)))
                    // Soft water bucket by paddock (map ranch cue)
                    let paddockBucketX = mx + 55
                    let paddockBucketY = my + 14
                    ctx.fill(Path(roundedRect: CGRect(x: paddockBucketX, y: paddockBucketY, width: 9, height: 8), cornerRadius: 2), with: .color(Color(red: 0.55, green: 0.58, blue: 0.60).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: paddockBucketX + 1, y: paddockBucketY + 1, width: 7, height: 3)), with: .color(Color(red: 0.40, green: 0.62, blue: 0.72).opacity(0.5)))
                    // Soft spare horseshoe by paddock bucket (map ranch cue)
                    let spareShoeX = paddockBucketX - 10
                    let spareShoeY = paddockBucketY + 2
                    ctx.stroke(Path(ellipseIn: CGRect(x: spareShoeX, y: spareShoeY, width: 8, height: 7)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.42).opacity(0.8)), lineWidth: 1.8)
                    // Soft farrier nail tin by spare shoe (map ranch cue)
                    let farrierNailTinX = spareShoeX - 7
                    let farrierNailTinY = spareShoeY + 1
                    ctx.fill(Path(roundedRect: CGRect(x: farrierNailTinX, y: farrierNailTinY, width: 5, height: 6), cornerRadius: 1), with: .color(Color(red: 0.55, green: 0.42, blue: 0.22).opacity(0.85)))
                    ctx.fill(Path(ellipseIn: CGRect(x: farrierNailTinX - 0.5, y: farrierNailTinY - 1.5, width: 6, height: 3)), with: .color(Color(red: 0.50, green: 0.38, blue: 0.20).opacity(0.8)))
                    // Soft barn-door straw threshold (map ranch cue)
                    let barnStrawX = bx + bw * 0.38
                    let barnStrawY = by + bh - 3
                    for i in 0..<5 {
                        ctx.fill(Path(CGRect(x: barnStrawX + CGFloat(i) * 4, y: barnStrawY + CGFloat(i % 2), width: 3, height: 1.5)), with: .color(Color(red: 0.78, green: 0.68, blue: 0.38).opacity(0.55)))
                    }
                    // Soft barn door latch bar (map ranch cue)
                    let barnLatchDoorW = bw * 0.28
                    let barnLatchDoorH = bh * 0.55
                    let barnLatchBarX = bx + bw * 0.36 + barnLatchDoorW - 2
                    let barnLatchBarY = by + bh - barnLatchDoorH * 0.45
                    ctx.fill(Path(roundedRect: CGRect(x: barnLatchBarX, y: barnLatchBarY, width: 10, height: 2.5), cornerRadius: 0.5), with: .color(Color(red: 0.40, green: 0.38, blue: 0.35).opacity(0.85)))
                    // Soft barn latch pin knob (map ranch cue)
                    let barnLatchPinKnobX = barnLatchBarX + 8
                    let barnLatchPinKnobY = barnLatchBarY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: barnLatchPinKnobX, y: barnLatchPinKnobY, width: 3.5, height: 3.5)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.9)))
                    // Soft barn weatherboard knot near latch (map ranch cue)
                    let barnWeatherboardKnotX = barnLatchBarX - 6
                    let barnWeatherboardKnotY = barnLatchBarY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: barnWeatherboardKnotX, y: barnWeatherboardKnotY, width: 4, height: 3)), with: .color(Color(red: 0.42, green: 0.32, blue: 0.22).opacity(0.55)))
                    // Soft barn hinge strap above latch (map ranch cue)
                    let barnHingeStrapX = barnLatchBarX - 12
                    let barnHingeStrapY = barnLatchBarY - 8
                    ctx.fill(Path(roundedRect: CGRect(x: barnHingeStrapX, y: barnHingeStrapY, width: 3, height: 10), cornerRadius: 0.5), with: .color(Color(red: 0.45, green: 0.42, blue: 0.38).opacity(0.85)))
                    // Soft barn hinge rivet dots (map ranch cue)
                    let barnHingeRivetX = barnHingeStrapX + 0.7
                    let barnHingeRivetY = barnHingeStrapY + 2
                    for i in 0..<3 {
                        ctx.fill(Path(ellipseIn: CGRect(x: barnHingeRivetX, y: barnHingeRivetY + CGFloat(i) * 3, width: 1.6, height: 1.6)), with: .color(Color(red: 0.35, green: 0.33, blue: 0.30).opacity(0.85)))
                    }
                    // Soft barn door gap shadow line (map ranch cue)
                    let barnDoorGapShadowX = barnLatchBarX - 14
                    let barnDoorGapShadowY = barnLatchBarY - 6
                    ctx.fill(Path(CGRect(x: barnDoorGapShadowX, y: barnDoorGapShadowY, width: 1.2, height: 14)), with: .color(Color(red: 0.12, green: 0.10, blue: 0.08).opacity(0.45)))
                    // Soft barn paint flake chip (map ranch cue)
                    let barnPaintFlakeX = barnLatchBarX + 2
                    let barnPaintFlakeY = barnLatchBarY + 6
                    ctx.fill(Path(ellipseIn: CGRect(x: barnPaintFlakeX, y: barnPaintFlakeY, width: 3, height: 2)), with: .color(Color(red: 0.62, green: 0.28, blue: 0.22).opacity(0.55)))
                    // Soft barn wall knot hole (map ranch cue)
                    let barnWallKnotX = barnLatchBarX + 8
                    let barnWallKnotY = barnLatchBarY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: barnWallKnotX, y: barnWallKnotY, width: 3, height: 2.5)), with: .color(Color(red: 0.28, green: 0.18, blue: 0.14).opacity(0.55)))
                    // Soft barn hinge rust streak (map ranch cue)
                    let barnHingeRustX = barnLatchBarX - 8
                    let barnHingeRustY = barnLatchBarY + 2
                    ctx.fill(Path(CGRect(x: barnHingeRustX, y: barnHingeRustY, width: 1.2, height: 5)), with: .color(Color(red: 0.55, green: 0.32, blue: 0.18).opacity(0.55)))
                    // Soft barn board seam line (map ranch cue)
                    let barnBoardSeamX = barnLatchBarX + 4
                    let barnBoardSeamY = barnLatchBarY - 8
                    ctx.fill(Path(CGRect(x: barnBoardSeamX, y: barnBoardSeamY, width: 0.9, height: 12)), with: .color(Color(red: 0.22, green: 0.14, blue: 0.10).opacity(0.4)))
                    // Soft barn latch catch plate (map ranch cue)
                    let barnLatchCatchPlateX = barnLatchBarX - 2
                    let barnLatchCatchPlateY = barnLatchBarY - 1
                    ctx.fill(Path(roundedRect: CGRect(x: barnLatchCatchPlateX, y: barnLatchCatchPlateY, width: 4, height: 3), cornerRadius: 0.6), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.8)))
                    // Soft barn nail head row (map ranch cue)
                    let barnNailHeadRowX = barnLatchCatchPlateX + 6
                    let barnNailHeadRowY = barnLatchCatchPlateY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: barnNailHeadRowX, y: barnNailHeadRowY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.42, green: 0.40, blue: 0.36).opacity(0.75)))
                    ctx.fill(Path(ellipseIn: CGRect(x: barnNailHeadRowX + 4, y: barnNailHeadRowY, width: 1.6, height: 1.6)), with: .color(Color(red: 0.42, green: 0.40, blue: 0.36).opacity(0.75)))
                    // Soft barn sill dust line (map ranch cue)
                    let barnSillDustLineX = barnNailHeadRowX - 4
                    let barnSillDustLineY = barnNailHeadRowY + 6
                    ctx.fill(Path(CGRect(x: barnSillDustLineX, y: barnSillDustLineY, width: 10, height: 1.1)), with: .color(Color(red: 0.55, green: 0.48, blue: 0.36).opacity(0.4)))
                    // Soft barn corner iron brace (map ranch cue)
                    let barnCornerIronBraceX = barnSillDustLineX - 2
                    let barnCornerIronBraceY = barnSillDustLineY - 8
                    ctx.fill(Path(CGRect(x: barnCornerIronBraceX, y: barnCornerIronBraceY, width: 1.2, height: 6)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.7)))
                    // Soft barn latch hasp shadow (map ranch cue)
                    let barnLatchHaspShadowX = barnCornerIronBraceX + 5
                    let barnLatchHaspShadowY = barnCornerIronBraceY + 2
                    ctx.fill(Path(roundedRect: CGRect(x: barnLatchHaspShadowX, y: barnLatchHaspShadowY, width: 3.5, height: 2.5), cornerRadius: 0.5), with: .color(Color(red: 0.18, green: 0.14, blue: 0.12).opacity(0.45)))
                    // Soft barn plank warp gap (map ranch cue)
                    let barnPlankWarpGapX = barnLatchHaspShadowX + 4
                    let barnPlankWarpGapY = barnLatchHaspShadowY - 3
                    ctx.fill(Path(CGRect(x: barnPlankWarpGapX, y: barnPlankWarpGapY, width: 0.9, height: 8)), with: .color(Color(red: 0.20, green: 0.14, blue: 0.10).opacity(0.4)))
                    // Soft barn door roller track (map ranch cue)
                    let barnDoorRollerTrackX = barnPlankWarpGapX - 6
                    let barnDoorRollerTrackY = barnPlankWarpGapY - 2
                    ctx.fill(Path(CGRect(x: barnDoorRollerTrackX, y: barnDoorRollerTrackY, width: 8, height: 1.2)), with: .color(Color(red: 0.38, green: 0.36, blue: 0.34).opacity(0.7)))
                    // Soft barn loft vent slit (map ranch cue)
                    let barnLoftVentSlitX = barnDoorRollerTrackX + 2
                    let barnLoftVentSlitY = barnDoorRollerTrackY - 6
                    ctx.fill(Path(CGRect(x: barnLoftVentSlitX, y: barnLoftVentSlitY, width: 3.5, height: 1.1)), with: .color(Color(red: 0.18, green: 0.14, blue: 0.10).opacity(0.55)))
                    // Soft barn hay loft pulley (map ranch cue)
                    let barnHayLoftPulleyX = barnLoftVentSlitX + 5
                    let barnHayLoftPulleyY = barnLoftVentSlitY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: barnHayLoftPulleyX, y: barnHayLoftPulleyY, width: 2.5, height: 2.5)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.34).opacity(0.75)))
                    // Soft barn cupola slat gap (map ranch cue)
                    let barnCupolaSlatGapX = barnHayLoftPulleyX - 4
                    let barnCupolaSlatGapY = barnHayLoftPulleyY - 4
                    ctx.fill(Path(CGRect(x: barnCupolaSlatGapX, y: barnCupolaSlatGapY, width: 2.2, height: 1)), with: .color(Color(red: 0.16, green: 0.12, blue: 0.08).opacity(0.5)))
                    // Soft barn door handle wear (map ranch cue)
                    let barnDoorHandleWearX = barnCupolaSlatGapX + 6
                    let barnDoorHandleWearY = barnCupolaSlatGapY + 8
                    ctx.fill(Path(ellipseIn: CGRect(x: barnDoorHandleWearX, y: barnDoorHandleWearY, width: 2.8, height: 2)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.32).opacity(0.65)))
                    // Soft barn siding nail row (map ranch cue)
                    let barnSidingNailRowX = barnDoorHandleWearX - 8
                    let barnSidingNailRowY = barnDoorHandleWearY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: barnSidingNailRowX, y: barnSidingNailRowY, width: 1.4, height: 1.4)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: barnSidingNailRowX, y: barnSidingNailRowY + 3, width: 1.4, height: 1.4)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    // Soft barn gutter drip mark (map ranch cue)
                    let barnGutterDripMarkX = barnSidingNailRowX + 10
                    let barnGutterDripMarkY = barnSidingNailRowY - 4
                    ctx.fill(Path(CGRect(x: barnGutterDripMarkX, y: barnGutterDripMarkY, width: 1, height: 4)), with: .color(Color(red: 0.35, green: 0.38, blue: 0.40).opacity(0.5)))
                    // Soft barn roof shingle lift (map ranch cue)
                    let barnRoofShingleLiftX = barnGutterDripMarkX - 3
                    let barnRoofShingleLiftY = barnGutterDripMarkY - 3
                    ctx.fill(Path(CGRect(x: barnRoofShingleLiftX, y: barnRoofShingleLiftY, width: 4, height: 1.2)), with: .color(Color(red: 0.42, green: 0.28, blue: 0.20).opacity(0.6)))
                    // Soft barn door track end (map ranch cue)
                    let barnDoorTrackEndX = barnRoofShingleLiftX + 6
                    let barnDoorTrackEndY = barnRoofShingleLiftY + 10
                    ctx.fill(Path(ellipseIn: CGRect(x: barnDoorTrackEndX, y: barnDoorTrackEndY, width: 2.2, height: 2.2)), with: .color(Color(red: 0.40, green: 0.38, blue: 0.36).opacity(0.7)))
                    // Soft barn window sill dust (map ranch cue)
                    let barnWindowSillDustX = barnDoorTrackEndX - 5
                    let barnWindowSillDustY = barnDoorTrackEndY - 6
                    ctx.fill(Path(CGRect(x: barnWindowSillDustX, y: barnWindowSillDustY, width: 5, height: 1)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.45)))
                    // Soft barn hinge rust speck (map ranch cue)
                    let barnHingeRustSpeckX = barnWindowSillDustX + 6
                    let barnHingeRustSpeckY = barnWindowSillDustY + 4
                    ctx.fill(Path(ellipseIn: CGRect(x: barnHingeRustSpeckX, y: barnHingeRustSpeckY, width: 1.8, height: 1.8)), with: .color(Color(red: 0.55, green: 0.32, blue: 0.20).opacity(0.65)))
                    // Soft barn cupola finial tip (map ranch cue)
                    let barnCupolaFinialTipX = barnHingeRustSpeckX - 2
                    let barnCupolaFinialTipY = barnHingeRustSpeckY - 8
                    ctx.fill(Path(ellipseIn: CGRect(x: barnCupolaFinialTipX, y: barnCupolaFinialTipY, width: 2, height: 2)), with: .color(Color(red: 0.45, green: 0.40, blue: 0.34).opacity(0.7)))
                    // Soft barn weathervane arrow tip (map ranch cue)
                    let barnWeathervaneArrowTipX = barnCupolaFinialTipX + 3
                    let barnWeathervaneArrowTipY = barnCupolaFinialTipY - 2
                    ctx.fill(Path(CGRect(x: barnWeathervaneArrowTipX, y: barnWeathervaneArrowTipY, width: 3.2, height: 1.2)), with: .color(Color(red: 0.55, green: 0.50, blue: 0.42).opacity(0.75)))
                    // Soft barn hay loft latch (map ranch cue)
                    let barnHayLoftLatchX = barnWeathervaneArrowTipX - 1
                    let barnHayLoftLatchY = barnWeathervaneArrowTipY + 10
                    ctx.fill(Path(CGRect(x: barnHayLoftLatchX, y: barnHayLoftLatchY, width: 2.5, height: 1.5)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    // Soft barn grain sack twist (map ranch cue)
                    let barnGrainSackTwistX = barnHayLoftLatchX + 4
                    let barnGrainSackTwistY = barnHayLoftLatchY + 2
                    ctx.fill(Path(ellipseIn: CGRect(x: barnGrainSackTwistX, y: barnGrainSackTwistY, width: 2.4, height: 2.8)), with: .color(Color(red: 0.62, green: 0.52, blue: 0.32).opacity(0.6)))
                    // Soft barn pitchfork tine tip (map ranch cue)
                    let barnPitchforkTineTipX = barnGrainSackTwistX - 3
                    let barnPitchforkTineTipY = barnGrainSackTwistY + 3
                    ctx.fill(Path(CGRect(x: barnPitchforkTineTipX, y: barnPitchforkTineTipY, width: 1.2, height: 4)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.46).opacity(0.7)))
                    // Soft barn milk can handle (map ranch cue)
                    let barnMilkCanHandleX = barnPitchforkTineTipX + 4
                    let barnMilkCanHandleY = barnPitchforkTineTipY - 1
                    ctx.fill(Path(ellipseIn: CGRect(x: barnMilkCanHandleX, y: barnMilkCanHandleY, width: 2.5, height: 2)), with: .color(Color(red: 0.55, green: 0.56, blue: 0.58).opacity(0.7)))
                    // Soft barn lantern bail hook (map ranch cue)
                    let barnLanternBailHookX = barnMilkCanHandleX - 2
                    let barnLanternBailHookY = barnMilkCanHandleY - 4
                    ctx.fill(Path(ellipseIn: CGRect(x: barnLanternBailHookX, y: barnLanternBailHookY, width: 2, height: 2)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.75)))
                    // Soft barn hay twine knot (map ranch cue)
                    let barnHayTwineKnotX = barnLanternBailHookX + 3
                    let barnHayTwineKnotY = barnLanternBailHookY + 5
                    ctx.fill(Path(ellipseIn: CGRect(x: barnHayTwineKnotX, y: barnHayTwineKnotY, width: 2.4, height: 2)), with: .color(Color(red: 0.72, green: 0.62, blue: 0.35).opacity(0.65)))
                    // Soft barn grain scoop lip (map ranch cue)
                    let barnGrainScoopLipX = barnHayTwineKnotX - 2
                    let barnGrainScoopLipY = barnHayTwineKnotY + 3
                    ctx.fill(Path(CGRect(x: barnGrainScoopLipX, y: barnGrainScoopLipY, width: 3.2, height: 1.2)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    // Soft barn pitchfork ferrule (map ranch cue)
                    let barnPitchforkFerruleX = barnGrainScoopLipX + 3
                    let barnPitchforkFerruleY = barnGrainScoopLipY - 2
                    ctx.fill(Path(ellipseIn: CGRect(x: barnPitchforkFerruleX, y: barnPitchforkFerruleY, width: 2, height: 1.8)), with: .color(Color(red: 0.52, green: 0.50, blue: 0.46).opacity(0.7)))
                    // Soft barn hay bale twine (map ranch cue)
                    let barnHayBaleTwineX = barnPitchforkFerruleX - 3
                    let barnHayBaleTwineY = barnPitchforkFerruleY + 4
                    ctx.fill(Path(CGRect(x: barnHayBaleTwineX, y: barnHayBaleTwineY, width: 3.5, height: 1.1)), with: .color(Color(red: 0.70, green: 0.60, blue: 0.32).opacity(0.65)))
                    // Soft barn oat sack seam (map ranch cue)
                    let barnOatSackSeamX = barnHayBaleTwineX + 2
                    let barnOatSackSeamY = barnHayBaleTwineY + 3
                    ctx.fill(Path(CGRect(x: barnOatSackSeamX, y: barnOatSackSeamY, width: 2.5, height: 1)), with: .color(Color(red: 0.58, green: 0.48, blue: 0.30).opacity(0.6)))
                    // Soft barn grain bin latch (map ranch cue)
                    let barnGrainBinLatchX = barnOatSackSeamX - 2
                    let barnGrainBinLatchY = barnOatSackSeamY - 3
                    ctx.fill(Path(CGRect(x: barnGrainBinLatchX, y: barnGrainBinLatchY, width: 2.5, height: 1.4)), with: .color(Color(red: 0.50, green: 0.48, blue: 0.44).opacity(0.7)))
                    // Soft barn lantern glass pane (map ranch cue)
                    let barnLanternGlassPaneX = barnGrainBinLatchX + 3
                    let barnLanternGlassPaneY = barnGrainBinLatchY - 2
                    ctx.fill(Path(CGRect(x: barnLanternGlassPaneX, y: barnLanternGlassPaneY, width: 2, height: 2.5)), with: .color(Color(red: 0.85, green: 0.80, blue: 0.55).opacity(0.55)))
                    // Soft barn hay loft hinge (map ranch cue)
                    let barnHayLoftHingeX = barnLanternGlassPaneX - 3
                    let barnHayLoftHingeY = barnLanternGlassPaneY + 3
                    ctx.fill(Path(CGRect(x: barnHayLoftHingeX, y: barnHayLoftHingeY, width: 2.6, height: 1.3)), with: .color(Color(red: 0.48, green: 0.46, blue: 0.42).opacity(0.7)))
                    ctx.fill(Path(ellipseIn: CGRect(x: mx, y: my, width: 36, height: 20)), with: .color(body))
                    ctx.fill(Path(ellipseIn: CGRect(x: mx + 24, y: my + 2, width: 16, height: 14)), with: .color(body.opacity(0.95)))
                    ctx.fill(Path(roundedRect: CGRect(x: mx - 4, y: my - 2, width: 8, height: 22), cornerRadius: 3), with: .color(mane))
                    for i in 0..<4 {
                        ctx.fill(Path(CGRect(x: mx + 4 + CGFloat(i) * 7, y: my + 16, width: 3, height: 12)), with: .color(body.opacity(0.88)))
                    }
                }

                // Farm name on the hanging gate sign
                Text(save.farmName)
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.65))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .frame(width: geo.size.width * 0.16)
                    .position(x: geo.size.width * 0.49, y: geo.size.height * 0.52 + 22)

                VStack(spacing: 6) {
                    Text("Day 1 · 7:00 AM")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.18))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color(red: 1.0, green: 0.94, blue: 0.72).opacity(0.92))
                        .clipShape(Capsule())
                    Text("Welcome home")
                        .font(.custom("AvenirNext-Bold", size: 29))
                        .foregroundStyle(.white)
                    Text(save.farmName)
                        .font(.custom("AvenirNext-DemiBold", size: 16))
                        .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.65))
                    Text("\(horseName) is waiting in the barn")
                        .font(.custom("AvenirNext-Medium", size: 13))
                        .foregroundStyle(.white.opacity(0.85))
                    Text(horseColor.uppercased())
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.35, green: 0.28, blue: 0.18))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(morganCoatColor.opacity(0.85))
                        .clipShape(Capsule())
                        .padding(.top, 2)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color.black.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .padding(.bottom, geo.size.height * 0.22)
            }
        }
        .allowsHitTesting(false)
    }
}

struct RanchButtonStyle: ButtonStyle {
    var primary: Bool
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.custom("AvenirNext-DemiBold", size: 17))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                primary
                    ? AnyShapeStyle(LinearGradient(
                        colors: [Color(red: 0.22, green: 0.55, blue: 0.42), Color(red: 0.14, green: 0.42, blue: 0.34)],
                        startPoint: .top, endPoint: .bottom
                    ))
                    : AnyShapeStyle(Color.white.opacity(0.88))
            )
            .foregroundStyle(primary ? Color.white : Color.primary)
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(primary ? Color.white.opacity(0.18) : Color.black.opacity(0.08), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(color: primary ? Color(red: 0.14, green: 0.42, blue: 0.34).opacity(0.35) : Color.black.opacity(0.08), radius: configuration.isPressed ? 2 : 6, y: configuration.isPressed ? 1 : 3)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .opacity(configuration.isPressed ? 0.92 : 1)
            .padding(.horizontal, 8)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}
