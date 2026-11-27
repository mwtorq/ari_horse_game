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
    private var profiles: [(id: String, name: String, farm: String, level: Int)] {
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
                                            if let s = GameSave.load(id: p.id) { onContinue(s) }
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
            VStack(spacing: 18) {
                Text(beat.title)
                    .font(.custom("AvenirNext-Bold", size: 26))
                    .foregroundStyle(.white)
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
                        s.save()
                        onFinished(s)
                    }
                }
                .buttonStyle(RanchButtonStyle(primary: true))
            }
        }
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
