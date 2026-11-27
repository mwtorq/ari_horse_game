import SwiftUI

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

struct CreatorFlowView: View {
    var onDone: (GameSave) -> Void
    @State private var playerName = ""
    @State private var horseName = ""
    @State private var farmName = "Emerald Pasture"
    @State private var look = PlayerLook.default
    @State private var coat: MorganCoat = .bay
    @State private var tack: AppearanceCatalog.Tack = .english

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.55, green: 0.75, blue: 0.92), Color(red: 0.42, green: 0.62, blue: 0.36)],
                startPoint: .top, endPoint: .bottom
            ).ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Create your rider & Morgan")
                        .font(.custom("AvenirNext-Bold", size: 26))
                    field("Your name", $playerName)
                    field("Horse name", $horseName)
                    field("Farm name", $farmName)
                    chip("Gender", PlayerGender.allCases, look.gender) { look.gender = $0 }
                    chip("Skin", SkinTone.allCases, look.skin) { look.skin = $0 }
                    chip("Hair color", HairColor.allCases, look.hairColor) { look.hairColor = $0 }
                    if look.gender == .female {
                        chip("Hair style", AppearanceCatalog.GirlHair.allCases, look.girlHair) { look.girlHair = $0 }
                    } else {
                        chip("Hair style", AppearanceCatalog.BoyHair.allCases, look.boyHair) { look.boyHair = $0 }
                    }
                    chip("Shirt", AppearanceCatalog.Shirt.allCases, look.shirt) { look.shirt = $0 }
                    chip("Pants", AppearanceCatalog.Pants.allCases, look.pants) { look.pants = $0 }
                    chip("Shoes", AppearanceCatalog.Shoes.allCases, look.shoes) { look.shoes = $0 }
                    chip("Morgan", MorganCoat.allCases, coat) { coat = $0 }
                    chip("Tack", AppearanceCatalog.Tack.allCases, tack) { tack = $0 }
                    Button("Begin story") {
                        var save = GameSave.newGame(
                            playerName: playerName,
                            horseName: horseName,
                            farmName: farmName,
                            look: look,
                            coat: coat,
                            tack: tack
                        )
                        save.save()
                        onDone(save)
                    }
                    .buttonStyle(RanchButtonStyle(primary: true))
                    .padding(.top, 8)
                }
                .padding(22)
            }
        }
    }

    private func field(_ title: String, _ text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.custom("AvenirNext-Medium", size: 13)).foregroundStyle(.secondary)
            TextField(title, text: text).textInputAutocapitalization(.words)
                .padding(10).background(Color.white.opacity(0.88)).clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    private func chip<T: Hashable & RawRepresentable>(_ title: String, _ options: [T], _ selected: T, _ set: @escaping (T) -> Void) -> some View where T.RawValue == String {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.custom("AvenirNext-Medium", size: 13)).foregroundStyle(.secondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(options, id: \.self) { opt in
                        let on = selected == opt
                        Button(opt.rawValue.replacingOccurrences(of: "_", with: " ")) { set(opt) }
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

struct OpeningNYCView: View {
    var save: GameSave
    var onFinished: (GameSave) -> Void
    @State private var step = 0

    private var beats: [(title: String, body: String, colors: [Color])] {
        [
            (
                "New York City",
                "You’re on the couch with your phone, rewatching yourself at five — riding a shaggy lesson horse at Great-Grandma Nina’s farm.",
                [Color(red: 0.12, green: 0.14, blue: 0.26), Color(red: 0.28, green: 0.32, blue: 0.48)]
            ),
            (
                "Mom calling",
                "Mom’s voice cracks: Nina has passed. She left you the farm — \(save.farmName). Pack tonight.",
                [Color(red: 0.18, green: 0.16, blue: 0.28), Color(red: 0.42, green: 0.28, blue: 0.38)]
            ),
            (
                "Then",
                "Photos of the barn fifteen years ago — bright paint, tidy stalls, clover high as your knees.",
                [Color(red: 0.35, green: 0.55, blue: 0.72), Color(red: 0.42, green: 0.62, blue: 0.38)]
            ),
            (
                "Now",
                "The same barn weathered and quiet. Grass overgrown. Your Morgan waits. Emerald Pasture is yours to restore.",
                [Color(red: 0.32, green: 0.38, blue: 0.28), Color(red: 0.45, green: 0.42, blue: 0.30)]
            ),
            (
                "Upstate",
                "Ride, care, show, plant, and make \(save.farmName) home again.",
                [Color(red: 0.40, green: 0.62, blue: 0.88), Color(red: 0.35, green: 0.58, blue: 0.32)]
            )
        ]
    }

    var body: some View {
        let beat = beats[min(step, beats.count - 1)]
        return ZStack {
            LinearGradient(colors: beat.colors, startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.45), value: step)
            if step == 0 {
                nycSkyline
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .ignoresSafeArea(edges: .bottom)
                    .opacity(0.88)
                    .allowsHitTesting(false)
            }
            VStack(spacing: 18) {
                Text(beat.title)
                    .font(.custom("AvenirNext-Bold", size: 26))
                    .foregroundStyle(.white)
                if step == 0 {
                    phoneCouch
                        .frame(height: 120)
                        .padding(.horizontal, 48)
                        .transition(.opacity.combined(with: .scale))
                }
                if step == 1 {
                    phoneCallBanner
                        .padding(.horizontal, 36)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                if step == 2 || step == 3 {
                    photoFrame(then: step == 2)
                        .frame(height: 140)
                        .padding(.horizontal, 36)
                        .transition(.opacity.combined(with: .scale))
                }
                Text(beat.body)
                    .font(.custom("AvenirNext-Medium", size: 17))
                    .foregroundStyle(.white.opacity(0.92))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)
                    .id(step)
                    .transition(.opacity)
                Button(step < beats.count - 1 ? "Next" : "Arrive at the farm") {
                    if step < beats.count - 1 {
                        withAnimation { step += 1 }
                    } else {
                        var s = save
                        s.introDone = true
                        s.discover(.house)
                        s.touchPlayed()
                        s.save()
                        onFinished(s)
                    }
                }
                .buttonStyle(RanchButtonStyle(primary: true))
            }
        }
    }

    /// NYC window silhouette (P03).
    private var nycSkyline: some View {
        GeometryReader { geo in
            Canvas { ctx, size in
                let base = size.height * 0.55
                var path = Path()
                path.move(to: CGPoint(x: 0, y: size.height))
                path.addLine(to: CGPoint(x: 0, y: base))
                let peaks: [(CGFloat, CGFloat)] = [
                    (0.05, 0.42), (0.12, 0.28), (0.18, 0.36), (0.26, 0.18),
                    (0.34, 0.30), (0.42, 0.22), (0.50, 0.12), (0.58, 0.26),
                    (0.66, 0.20), (0.74, 0.32), (0.82, 0.24), (0.90, 0.34), (1.0, 0.40)
                ]
                for p in peaks {
                    path.addLine(to: CGPoint(x: size.width * p.0, y: size.height * p.1))
                }
                path.addLine(to: CGPoint(x: size.width, y: size.height))
                path.closeSubpath()
                ctx.fill(path, with: .color(Color.black.opacity(0.45)))
                for i in 0..<18 {
                    let x = size.width * (0.08 + CGFloat(i) * 0.05)
                    let y = size.height * (0.22 + CGFloat((i * 7) % 5) * 0.04)
                    let r = CGRect(x: x, y: y, width: 3, height: 4)
                    ctx.fill(Path(r), with: .color(Color.yellow.opacity(0.35 + Double(i % 3) * 0.1)))
                }
            }
            .frame(width: geo.size.width, height: geo.size.height * 0.55)
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
    }

    private var phoneCouch: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(red: 0.28, green: 0.30, blue: 0.38).opacity(0.9))
            HStack(spacing: 14) {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(red: 0.12, green: 0.14, blue: 0.18))
                    .frame(width: 54, height: 88)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(red: 0.35, green: 0.55, blue: 0.42))
                            .padding(6)
                    )
                VStack(alignment: .leading, spacing: 6) {
                    Capsule().fill(Color.white.opacity(0.25)).frame(width: 90, height: 8)
                    Capsule().fill(Color.white.opacity(0.18)).frame(width: 70, height: 6)
                    Text("Old lesson video")
                        .font(.custom("AvenirNext-Medium", size: 11))
                        .foregroundStyle(.white.opacity(0.7))
                }
                Spacer(minLength: 0)
            }
            .padding(16)
        }
    }

    private var phoneCallBanner: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color(red: 0.72, green: 0.55, blue: 0.48))
                .frame(width: 44, height: 44)
                .overlay(Text("M").font(.custom("AvenirNext-Bold", size: 18)).foregroundStyle(.white))
            VStack(alignment: .leading, spacing: 2) {
                Text("Mom").font(.custom("AvenirNext-DemiBold", size: 16)).foregroundStyle(.white)
                Text("Incoming call…").font(.custom("AvenirNext-Medium", size: 12)).foregroundStyle(.white.opacity(0.75))
            }
            Spacer()
            Circle().fill(Color(red: 0.22, green: 0.72, blue: 0.42)).frame(width: 36, height: 36)
            Circle().fill(Color(red: 0.82, green: 0.28, blue: 0.28)).frame(width: 36, height: 36)
        }
        .padding(14)
        .background(Color.black.opacity(0.45))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    /// Soft then/now barn “photos” (P03) — ranch neutrals, not pink.
    private func photoFrame(then: Bool) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color.white.opacity(0.92))
                .shadow(color: .black.opacity(0.25), radius: 8, y: 4)
            VStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: then
                                ? [Color(red: 0.55, green: 0.72, blue: 0.88), Color(red: 0.42, green: 0.68, blue: 0.40)]
                                : [Color(red: 0.45, green: 0.42, blue: 0.32), Color(red: 0.38, green: 0.34, blue: 0.26)],
                            startPoint: .top, endPoint: .bottom
                        )
                    )
                    .overlay(alignment: .bottom) {
                        HStack(spacing: 6) {
                            Capsule().fill(Color(red: 0.62, green: 0.28, blue: 0.24).opacity(then ? 1 : 0.55))
                                .frame(width: 52, height: 28)
                            Capsule().fill(Color(red: 0.35, green: 0.55, blue: 0.32).opacity(then ? 0.9 : 0.35))
                                .frame(width: 36, height: 18)
                        }
                        .padding(10)
                    }
                    .padding(10)
                Text(then ? "Nina’s barn — then" : "Nina’s barn — now")
                    .font(.custom("AvenirNext-DemiBold", size: 12))
                    .foregroundStyle(Color(red: 0.25, green: 0.22, blue: 0.18))
            }
        }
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
