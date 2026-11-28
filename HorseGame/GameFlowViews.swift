import SwiftUI
import UIKit

enum AppPhase: Equatable {
    case title
    case creator
    case opening
    case playing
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
                        Button(t.rawValue) { withAnimation(.easeInOut(duration: 0.2)) { tab = t } }
                            .font(.custom("AvenirNext-DemiBold", size: 15))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(tab == t ? Color.white.opacity(0.95) : Color.black.opacity(0.06))
                            .foregroundStyle(tab == t ? Color(red: 0.18, green: 0.42, blue: 0.34) : .primary)
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)

                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        if tab == .you {
                            Text("Create your profile")
                                .font(.custom("AvenirNext-Bold", size: 24))
                            field("Your name", $playerName, "Ari")
                            field("Farm name", $farmName, "Emerald Pasture")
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
                            HStack(spacing: 10) {
                                Button("← Back") { withAnimation { tab = .you } }
                                    .buttonStyle(RanchButtonStyle(primary: false))
                                Button("Begin the story") { finish(skipStory: false) }
                                    .buttonStyle(RanchButtonStyle(primary: true))
                            }
                            Button("Skip story") { finish(skipStory: true) }
                                .buttonStyle(RanchButtonStyle(primary: false))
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
            Canvas { ctx, size in
                let floor = Path(ellipseIn: CGRect(x: size.width * 0.12, y: size.height * 0.72, width: size.width * 0.76, height: size.height * 0.22))
                ctx.fill(floor, with: .color(Color(red: 0.78, green: 0.88, blue: 0.68)))
                drawPreviewHorse(ctx: ctx, size: size, t: t)
                drawPreviewRider(ctx: ctx, size: size, t: t)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.55))
                .padding(.horizontal, 14)
        )
    }

    private func drawPreviewRider(ctx: GraphicsContext, size: CGSize, t: Double) {
        let cx = size.width * 0.62 + sin(t * 0.4) * 6
        let cy = size.height * 0.52
        let skin = color(for: look.skin)
        let hair = color(for: look.hairColor)
        let shirt = Color(uiColor: look.shirt.color)
        let pants = Color(uiColor: look.pants.color)
        ctx.fill(Path(ellipseIn: CGRect(x: cx - 14, y: cy - 58, width: 28, height: 30)), with: .color(skin))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 16, y: cy - 30, width: 32, height: 36), cornerRadius: 8), with: .color(shirt))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 14, y: cy + 4, width: 28, height: 34), cornerRadius: 6), with: .color(pants))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 16, y: cy + 34, width: 14, height: 10), cornerRadius: 3), with: .color(Color(red: 0.35, green: 0.22, blue: 0.14)))
        ctx.fill(Path(roundedRect: CGRect(x: cx + 2, y: cy + 34, width: 14, height: 10), cornerRadius: 3), with: .color(Color(red: 0.35, green: 0.22, blue: 0.14)))
        if look.gender == .female {
            ctx.fill(Path(ellipseIn: CGRect(x: cx - 22, y: cy - 62, width: 44, height: 28)), with: .color(hair.opacity(0.95)))
        } else {
            ctx.fill(Path(ellipseIn: CGRect(x: cx - 16, y: cy - 62, width: 32, height: 16)), with: .color(hair))
        }
    }

    private func drawPreviewHorse(ctx: GraphicsContext, size: CGSize, t: Double) {
        let cx = size.width * 0.34 + cos(t * 0.35) * 5
        let cy = size.height * 0.58
        let coatColors = Theme.horseCoat(coat)
        let body = Color(uiColor: coatColors.body)
        let mane = Color(uiColor: coatColors.mane)
        ctx.fill(Path(roundedRect: CGRect(x: cx - 46, y: cy - 18, width: 78, height: 34), cornerRadius: 16), with: .color(body))
        ctx.fill(Path(ellipseIn: CGRect(x: cx + 28, y: cy - 36, width: 32, height: 28)), with: .color(body))
        ctx.fill(Path(roundedRect: CGRect(x: cx + 48, y: cy - 28, width: 18, height: 10), cornerRadius: 4), with: .color(body))
        for xOff in [-36.0, -18.0, 8.0, 26.0] as [CGFloat] {
            ctx.fill(Path(roundedRect: CGRect(x: cx + xOff, y: cy + 12, width: 8, height: 28), cornerRadius: 3), with: .color(body.opacity(0.92)))
        }
        ctx.fill(Path(roundedRect: CGRect(x: cx - 52, y: cy - 10, width: 10, height: 36), cornerRadius: 4), with: .color(mane))
        let pad = Color(uiColor: tack == .western
            ? UIColor(red: 0.55, green: 0.38, blue: 0.22, alpha: 1)
            : UIColor(red: 0.22, green: 0.18, blue: 0.14, alpha: 1))
        ctx.fill(Path(roundedRect: CGRect(x: cx - 18, y: cy - 22, width: 36, height: 14), cornerRadius: 4), with: .color(pad))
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
}

struct OpeningNYCView: View {
    var save: GameSave
    var onFinished: (GameSave) -> Void

    @State private var beat: OpeningBeat = .nycIntro
    @State private var callAnswered = false
    @State private var ringPulse = false
    @State private var fadeOut = false
    @State private var autoTask: Task<Void, Never>?

    private var horseName: String { save.activeHorse?.name ?? "Clover" }
    private var horseColor: String { (save.activeHorse?.coat ?? .bay).rawValue }
    private var horseSex: String { save.activeHorse?.sex ?? "mare" }

    var body: some View {
        ZStack {
            sceneBackground.ignoresSafeArea()

            switch beat {
            case .nycIntro, .memoryVideo, .ninaLine, .missHay:
                nycApartmentScene(showingPhone: true)
            case .momRing:
                nycApartmentScene(showingPhone: false)
                callOverlay
            case .callSit, .callPassed, .callOh, .callCowgirl, .callFarm, .callHorse, .callMe, .callPhotos:
                nycApartmentScene(showingPhone: false)
            case .photoShow, .photoMess, .photoBringBack, .photoComing:
                photoScene
            case .driveCity, .driveHills, .driveHello, .driveArrive:
                driveScene
            }

            VStack {
                HStack {
                    Spacer()
                    Button("Skip ▸▸") { finish() }
                        .font(.custom("AvenirNext-DemiBold", size: 14))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14).padding(.vertical, 8)
                        .background(Color.black.opacity(0.35))
                        .clipShape(Capsule())
                }
                .padding(.top, 12)
                .padding(.trailing, 16)
                Spacer()
                if let line = currentLine {
                    subtitleBar(speaker: line.0, text: line.1)
                        .padding(.horizontal, 16)
                        .padding(.bottom, beat == .momRing ? 120 : 28)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .onTapGesture { advance() }
                }
            }

            if fadeOut {
                Color.black.opacity(0.85).ignoresSafeArea().transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: beat)
        .onAppear { scheduleAdvance() }
        .onDisappear { autoTask?.cancel() }
        .onChange(of: beat) { _, _ in scheduleAdvance() }
    }

    // MARK: Dialogue

    private var currentLine: (String, String)? {
        switch beat {
        case .nycIntro: return ("", "New York City.")
        case .memoryVideo: return ("", "An old video on my phone: me at five, on the brown lesson horse at Great-Grandma Nina's farm.")
        case .ninaLine: return ("Great-Grandma Nina (video)", "Heels down, sweetheart! Look at you go!")
        case .missHay: return ("", "I watch it whenever I miss the smell of hay.")
        case .momRing: return nil
        case .callSit: return ("Mom", "Hi sweetheart. Are you sitting down?")
        case .callPassed: return (save.playerName, "I'm on the couch. Mom, what's wrong?")
        case .callOh: return ("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.")
        case .callCowgirl: return (save.playerName, "Oh, Mom…")
        case .callFarm: return ("Mom", "She was ninety-eight, and she talked about you right up to the end. Her little cowgirl in the pink helmet.")
        case .callHorse: return ("Mom", "Honey… she left you the farm. \(save.farmName). All of it.")
        case .callMe: return ("Mom", "And \(horseName), her \(horseColor) Morgan \(horseSex), is still in the barn. Waiting for you.")
        case .callPhotos: return (save.playerName, "Me? The whole farm?")
        case .photoShow: return ("Mom", "I'm sending you some pictures. It isn't quite how you remember it.")
        case .photoMess: return ("Mom", "The barn lost its red, and the yard's a mess since her knees gave out.")
        case .photoBringBack: return ("Mom", "But Nina always said you'd be the one to bring it back.")
        case .photoComing: return (save.playerName, "Then I'm coming home, Mom. I'm moving to the farm.")
        case .driveCity: return ("", "Two weeks later. One car, three boxes, and a whole new life.")
        case .driveHills: return ("", "The city shrinks in the mirror. The hills turn gold and red.")
        case .driveHello: return ("", "Goodbye, city. Hello, upstate.")
        case .driveArrive: return ("", "Next stop: \(save.farmName).")
        }
    }

    private var dwellMs: UInt64 {
        switch beat {
        case .nycIntro: return 2_800
        case .memoryVideo: return 4_600
        case .ninaLine: return 3_400
        case .missHay: return 3_400
        case .momRing: return 7_000
        case .callSit, .callPassed: return 3_000
        case .callOh: return 4_400
        case .callCowgirl: return 2_400
        case .callFarm: return 5_000
        case .callHorse: return 4_200
        case .callMe: return 4_400
        case .callPhotos: return 2_600
        case .photoShow: return 3_800
        case .photoMess: return 4_200
        case .photoBringBack, .photoComing: return 3_800
        case .driveCity: return 4_400
        case .driveHills: return 4_000
        case .driveHello, .driveArrive: return 3_600
        }
    }

    private func scheduleAdvance() {
        autoTask?.cancel()
        let wait = dwellMs
        let current = beat
        autoTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: wait * 1_000_000)
            guard !Task.isCancelled, beat == current else { return }
            if beat == .momRing, !callAnswered {
                advance()
            } else if beat != .momRing {
                advance()
            }
        }
        if beat == .momRing {
            ringPulse = true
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
            withAnimation {
                fadeOut = true
            }
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 500_000_000)
                fadeOut = false
                withAnimation { beat = .driveCity }
            }
            return
        }
        withAnimation { beat = OpeningBeat.allCases[idx + 1] }
    }

    private func finish() {
        autoTask?.cancel()
        var s = save
        s.introDone = true
        s.discover(.house)
        s.touchPlayed()
        s.save()
        onFinished(s)
    }

    private func subtitleBar(speaker: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            if !speaker.isEmpty {
                Text(speaker)
                    .font(.custom("AvenirNext-DemiBold", size: 13))
                    .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))
            }
            Text(text)
                .font(.custom("AvenirNext-Medium", size: 16))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color.black.opacity(0.55))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    // MARK: Scenes

    private var sceneBackground: some View {
        Group {
            switch beat {
            case .driveCity, .driveHills, .driveHello, .driveArrive:
                LinearGradient(
                    colors: [Color(red: 0.55, green: 0.72, blue: 0.92), Color(red: 0.85, green: 0.62, blue: 0.38)],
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
            ZStack(alignment: .bottom) {
                // Room walls / floor
                VStack(spacing: 0) {
                    ZStack {
                        Color(red: 0.95, green: 0.92, blue: 0.88)
                        skylineWindow
                            .frame(height: geo.size.height * 0.42)
                            .padding(.top, geo.size.height * 0.08)
                            .padding(.horizontal, 18)
                    }
                    .frame(height: geo.size.height * 0.55)
                    Color(red: 0.68, green: 0.52, blue: 0.38)
                        .frame(maxHeight: .infinity)
                }

                // OTS couch: rider shoulder + phone held so screen faces camera (B25/B95).
                HStack(alignment: .bottom, spacing: 0) {
                    couchBlock
                        .frame(width: min(200, geo.size.width * 0.42), height: 110)
                    Spacer(minLength: 0)
                }
                .padding(.leading, 16)
                .padding(.bottom, geo.size.height * 0.16)

                if showingPhone {
                    phoneWithMemory
                        .position(x: geo.size.width * 0.58, y: geo.size.height * 0.52)
                        .transition(.opacity.combined(with: .scale))
                }

                Circle()
                    .fill(Color(red: 1.0, green: 0.92, blue: 0.75).opacity(0.35))
                    .frame(width: 120, height: 120)
                    .blur(radius: 30)
                    .position(x: geo.size.width * 0.22, y: geo.size.height * 0.38)
            }
        }
        .allowsHitTesting(false)
    }

    private var skylineWindow: some View {
        TimelineView(.animation(minimumInterval: 1 / 20)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            Canvas { ctx, size in
                let grad = Gradient(colors: [
                    Color(red: 0.16, green: 0.16, blue: 0.35),
                    Color(red: 0.85, green: 0.42, blue: 0.48),
                    Color(red: 0.95, green: 0.72, blue: 0.47)
                ])
                ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .linearGradient(grad, startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)))
                var x: CGFloat = 0
                var i = 0
                while x < size.width {
                    let w = 18 + CGFloat((i * 17) % 40)
                    let h = size.height * (0.35 + CGFloat((i * 13) % 50) / 100)
                    let rect = CGRect(x: x, y: size.height - h, width: w, height: h)
                    ctx.fill(Path(rect), with: .color(Color(red: 0.12, green: 0.12, blue: 0.2)))
                    for wy in stride(from: size.height - h + 8, to: size.height - 8, by: 12) {
                        for wx in stride(from: x + 4, to: x + w - 4, by: 9) {
                            if (i + Int(wx) + Int(wy) + Int(t * 2)) % 5 == 0 {
                                ctx.fill(Path(CGRect(x: wx, y: wy, width: 4, height: 5)), with: .color(Color(red: 1, green: 0.85, blue: 0.55).opacity(0.85)))
                            }
                        }
                    }
                    x += w + 2
                    i += 1
                }
                // Mullions
                for mx in [size.width * 0.33, size.width * 0.66] {
                    ctx.fill(Path(CGRect(x: mx - 2, y: 0, width: 4, height: size.height)), with: .color(.white.opacity(0.85)))
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white, lineWidth: 3))
        }
    }

    private var couchBlock: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(red: 0.48, green: 0.54, blue: 0.66))
                .frame(height: 48)
                .padding(.leading, 18)
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(red: 0.42, green: 0.48, blue: 0.60))
                .frame(width: 28, height: 90)
            Capsule()
                .fill(Color(red: 0.95, green: 0.66, blue: 0.75))
                .frame(width: 36, height: 28)
                .offset(x: 40, y: -42)
            // Rider silhouette on couch
            VStack(spacing: 0) {
                Circle().fill(Color(uiColor: Theme.skinLight)).frame(width: 28, height: 28)
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(red: 0.35, green: 0.42, blue: 0.62))
                    .frame(width: 36, height: 40)
            }
            .offset(x: 70, y: -55)
        }
    }

    /// B95 / storyboard beat 1: pastel-pink phone turned so the screen faces the camera.
    private var phoneWithMemory: some View {
        TimelineView(.animation(minimumInterval: 1 / 24)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            ZStack {
                // Soft rubbery pink shell — screen plane toward viewer (OTS).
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
                        Canvas { ctx, size in
                            // Memory lesson video (right-side-up, screen facing camera).
                            ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(Color(red: 0.55, green: 0.78, blue: 0.95)))
                            ctx.fill(Path(CGRect(x: 0, y: size.height * 0.52, width: size.width, height: size.height * 0.48)), with: .color(Color(red: 0.42, green: 0.72, blue: 0.38)))
                            let barnX = size.width * 0.12
                            ctx.fill(Path(CGRect(x: barnX, y: size.height * 0.34, width: size.width * 0.42, height: size.height * 0.28)), with: .color(Color(red: 0.72, green: 0.28, blue: 0.24)))
                            let hx = size.width * (0.52 + 0.14 * sin(t * 0.9))
                            let hy = size.height * 0.58
                            ctx.fill(Path(ellipseIn: CGRect(x: hx, y: hy, width: 22, height: 14)), with: .color(Color(red: 0.45, green: 0.28, blue: 0.16)))
                            ctx.fill(Path(ellipseIn: CGRect(x: hx + 5, y: hy - 12, width: 12, height: 12)), with: .color(Color(uiColor: Theme.skinLight)))
                            // Pink helmet (storyboard)
                            ctx.fill(Path(ellipseIn: CGRect(x: hx + 4, y: hy - 16, width: 14, height: 8)), with: .color(Color(red: 0.95, green: 0.66, blue: 0.75)))
                            // Nina walking behind
                            let nx = size.width * (0.22 + 0.05 * sin(t * 0.7))
                            ctx.fill(Path(ellipseIn: CGRect(x: nx, y: size.height * 0.48, width: 10, height: 10)), with: .color(Color(uiColor: Theme.skinLight)))
                            ctx.fill(Path(roundedRect: CGRect(x: nx - 2, y: size.height * 0.54, width: 14, height: 18), cornerRadius: 3), with: .color(Color(red: 0.78, green: 0.60, blue: 0.66)))
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .padding(6)
                    }
            }
            // Slight tilt only — screen still faces the camera (B95).
            .rotation3DEffect(.degrees(6), axis: (x: 0.15, y: 1, z: 0), perspective: 0.55)
            .rotationEffect(.degrees(-4))
        }
    }

    private var callOverlay: some View {
        VStack {
            Spacer()
            VStack(spacing: 14) {
                Text("Mom ❤")
                    .font(.custom("AvenirNext-Bold", size: 28))
                    .foregroundStyle(.white)
                Text("incoming call…")
                    .font(.custom("AvenirNext-Medium", size: 15))
                    .foregroundStyle(.white.opacity(0.75))
                HStack(spacing: 36) {
                    Button {
                        callAnswered = true
                        advance()
                    } label: {
                        VStack(spacing: 6) {
                            Circle()
                                .fill(Color(red: 0.22, green: 0.72, blue: 0.42))
                                .frame(width: 64, height: 64)
                                .scaleEffect(ringPulse ? 1.08 : 1.0)
                                .animation(.easeInOut(duration: 0.55).repeatForever(autoreverses: true), value: ringPulse)
                                .overlay(
                                    Image(systemName: "phone.fill")
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                )
                            Text("Answer").font(.custom("AvenirNext-DemiBold", size: 13)).foregroundStyle(.white)
                        }
                    }
                    Button {
                        callAnswered = true
                        advance()
                    } label: {
                        VStack(spacing: 6) {
                            Circle()
                                .fill(Color(red: 0.82, green: 0.28, blue: 0.28))
                                .frame(width: 64, height: 64)
                                .overlay(
                                    Image(systemName: "phone.down.fill")
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                )
                            Text("Decline").font(.custom("AvenirNext-DemiBold", size: 13)).foregroundStyle(.white.opacity(0.8))
                        }
                    }
                }
                .padding(.top, 8)
            }
            .padding(28)
            .frame(maxWidth: 340)
            .background(Color.black.opacity(0.55))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .padding(.bottom, 48)
        }
    }

    private var photoScene: some View {
        VStack(spacing: 16) {
            Text("Mom sent 2 photos")
                .font(.custom("AvenirNext-Bold", size: 20))
                .foregroundStyle(.white)
                .padding(.top, 56)
            HStack(spacing: 12) {
                farmPhotoCard(weathered: false, caption: "Then — the summer you were five")
                farmPhotoCard(weathered: true, caption: "Now — \(save.farmName) today")
            }
            .padding(.horizontal, 14)
            Spacer()
        }
    }

    private func farmPhotoCard(weathered: Bool, caption: String) -> some View {
        VStack(spacing: 8) {
            Canvas { ctx, size in
                let sky = weathered
                    ? Color(red: 0.72, green: 0.75, blue: 0.78)
                    : Color(red: 0.60, green: 0.82, blue: 0.94)
                let grass = weathered
                    ? Color(red: 0.54, green: 0.60, blue: 0.35)
                    : Color(red: 0.42, green: 0.75, blue: 0.35)
                let barn = weathered
                    ? Color(red: 0.54, green: 0.48, blue: 0.44)
                    : Color(red: 0.72, green: 0.20, blue: 0.22)
                ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(sky))
                ctx.fill(Path(CGRect(x: 0, y: size.height * 0.55, width: size.width, height: size.height * 0.45)), with: .color(grass))
                let bx = size.width * 0.22
                let by = size.height * 0.32
                let bw = size.width * 0.48
                let bh = size.height * 0.38
                ctx.fill(Path(CGRect(x: bx, y: by, width: bw, height: bh)), with: .color(barn))
                var roof = Path()
                roof.move(to: CGPoint(x: bx - 6, y: by))
                roof.addLine(to: CGPoint(x: bx + bw / 2, y: by - size.height * 0.14))
                roof.addLine(to: CGPoint(x: bx + bw + 6, y: by))
                roof.closeSubpath()
                ctx.fill(roof, with: .color(weathered ? Color(red: 0.35, green: 0.34, blue: 0.32) : Color(red: 0.35, green: 0.38, blue: 0.42)))
                // Fence
                for i in 0..<6 {
                    let fx = size.width * 0.08 + CGFloat(i) * size.width * 0.14
                    ctx.fill(Path(CGRect(x: fx, y: size.height * 0.68, width: 4, height: size.height * 0.12)), with: .color(weathered ? Color(red: 0.55, green: 0.5, blue: 0.42) : .white))
                }
                if weathered {
                    for i in 0..<8 {
                        let wx = size.width * (0.1 + CGFloat(i) * 0.1)
                        ctx.fill(Path(ellipseIn: CGRect(x: wx, y: size.height * 0.72, width: 8, height: 14)), with: .color(Color(red: 0.42, green: 0.48, blue: 0.22)))
                    }
                } else {
                    for i in 0..<7 {
                        let fx = size.width * (0.12 + CGFloat(i) * 0.1)
                        ctx.fill(Path(ellipseIn: CGRect(x: fx, y: size.height * 0.78, width: 7, height: 7)), with: .color(Color(red: 1.0, green: 0.55, blue: 0.70)))
                    }
                }
            }
            .aspectRatio(4 / 3, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.9), lineWidth: 3))

            Text(caption)
                .font(.custom("AvenirNext-Medium", size: 11))
                .foregroundStyle(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(10)
        .background(Color.white.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var driveScene: some View {
        TimelineView(.animation(minimumInterval: 1 / 30)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            GeometryReader { geo in
                ZStack(alignment: .bottom) {
                    // Hills
                    Canvas { ctx, size in
                        var far = Path()
                        far.move(to: CGPoint(x: 0, y: size.height))
                        for i in 0...20 {
                            let x = size.width * CGFloat(i) / 20
                            let y = size.height * (0.42 + 0.08 * sin(CGFloat(t * 0.3) + CGFloat(i) * 0.5))
                            far.addLine(to: CGPoint(x: x, y: y))
                        }
                        far.addLine(to: CGPoint(x: size.width, y: size.height))
                        far.closeSubpath()
                        ctx.fill(far, with: .color(Color(red: 0.72, green: 0.48, blue: 0.28).opacity(0.7)))

                        var near = Path()
                        near.move(to: CGPoint(x: 0, y: size.height))
                        for i in 0...20 {
                            let x = size.width * CGFloat(i) / 20
                            let y = size.height * (0.55 + 0.06 * sin(CGFloat(t * 0.55) + CGFloat(i) * 0.7))
                            near.addLine(to: CGPoint(x: x, y: y))
                        }
                        near.addLine(to: CGPoint(x: size.width, y: size.height))
                        near.closeSubpath()
                        ctx.fill(near, with: .color(Color(red: 0.45, green: 0.62, blue: 0.32)))

                        // Road
                        var road = Path()
                        road.move(to: CGPoint(x: size.width * 0.35, y: size.height * 0.58))
                        road.addLine(to: CGPoint(x: size.width * 0.65, y: size.height * 0.58))
                        road.addLine(to: CGPoint(x: size.width * 1.05, y: size.height))
                        road.addLine(to: CGPoint(x: -size.width * 0.05, y: size.height))
                        road.closeSubpath()
                        ctx.fill(road, with: .color(Color(red: 0.35, green: 0.35, blue: 0.38)))
                        for i in 0..<8 {
                            let p = (CGFloat(i) + CGFloat(t.truncatingRemainder(dividingBy: 1))) / 8
                            let y = size.height * (0.62 + p * 0.38)
                            let w = 4 + p * 10
                            ctx.fill(Path(CGRect(x: size.width * 0.5 - w / 2, y: y, width: w, height: 10 + p * 12)), with: .color(Color.yellow.opacity(0.85)))
                        }
                    }

                    // Car
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(red: 0.85, green: 0.45, blue: 0.55))
                        .frame(width: 120, height: 42)
                        .overlay(alignment: .top) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color(red: 0.75, green: 0.88, blue: 0.95).opacity(0.85))
                                .frame(width: 70, height: 28)
                                .offset(y: -18)
                        }
                        .overlay(alignment: .bottomLeading) {
                            Circle().fill(Color.black).frame(width: 22, height: 22).offset(x: 12, y: 10)
                        }
                        .overlay(alignment: .bottomTrailing) {
                            Circle().fill(Color.black).frame(width: 22, height: 22).offset(x: -12, y: 10)
                        }
                        .offset(y: -geo.size.height * 0.18 + sin(t * 6) * 2)
                        .shadow(color: .black.opacity(0.25), radius: 6, y: 4)
                }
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
            .background(primary ? Color(red: 0.18, green: 0.48, blue: 0.38) : Color.white.opacity(0.85))
            .foregroundStyle(primary ? Color.white : Color.primary)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .padding(.horizontal, 8)
    }
}
