import SwiftUI

/// First-launch creator: player + Morgan + farm name (all options unlocked).
struct OnboardingView: View {
    var onDone: (PlayerProfile) -> Void

    @State private var playerName = ""
    @State private var horseName = ""
    @State private var farmName = "Emerald Pasture"
    @State private var gender: PlayerGender = .female
    @State private var skin: SkinTone = .light
    @State private var hair: HairColor = .brown
    @State private var coat: MorganCoat = .bay

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.45, green: 0.72, blue: 0.95),
                    Color(red: 0.42, green: 0.72, blue: 0.38)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Horse Game")
                        .font(.custom("AvenirNext-Bold", size: 36))
                        .foregroundStyle(Color(red: 0.12, green: 0.18, blue: 0.16))

                    Text("Design your rider and starting Morgan, then ride Emerald Pasture natively on iPhone and iPad.")
                        .font(.custom("AvenirNext-Medium", size: 15))
                        .foregroundStyle(Color(red: 0.18, green: 0.24, blue: 0.22).opacity(0.9))

                    groupCard {
                        labeledField("Your name", text: $playerName)
                        labeledField("Horse name", text: $horseName)
                        labeledField("Farm name", text: $farmName)
                    }

                    groupCard {
                        pickerRow("Rider", selection: $gender, options: PlayerGender.allCases) { $0.rawValue.capitalized }
                        pickerRow("Skin", selection: $skin, options: SkinTone.allCases) { $0.rawValue.capitalized }
                        pickerRow("Hair", selection: $hair, options: HairColor.allCases) { $0.rawValue.capitalized }
                        pickerRow("Morgan", selection: $coat, options: MorganCoat.allCases) { $0.rawValue.capitalized }
                    }

                    Button(action: finish) {
                        Text("Start riding")
                            .font(.custom("AvenirNext-DemiBold", size: 18))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(red: 0.18, green: 0.48, blue: 0.38))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                    .padding(.top, 8)
                }
                .padding(24)
            }
        }
    }

    private func groupCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.88))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func labeledField(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.custom("AvenirNext-Medium", size: 13))
                .foregroundStyle(.secondary)
            TextField(title, text: text)
                .textInputAutocapitalization(.words)
                .font(.custom("AvenirNext-Medium", size: 16))
        }
    }

    private func pickerRow<T: Hashable>(
        _ title: String,
        selection: Binding<T>,
        options: [T],
        label: @escaping (T) -> String
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.custom("AvenirNext-Medium", size: 13))
                .foregroundStyle(.secondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(options, id: \.self) { option in
                        let selected = selection.wrappedValue == option
                        Button {
                            selection.wrappedValue = option
                        } label: {
                            Text(label(option))
                                .font(.custom("AvenirNext-DemiBold", size: 14))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(selected ? Color(red: 0.18, green: 0.48, blue: 0.38) : Color.black.opacity(0.06))
                                .foregroundStyle(selected ? Color.white : Color.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private func finish() {
        var profile = PlayerProfile.defaults
        profile.playerName = PlayerProfile.clampName(playerName, fallback: "Rider")
        profile.horseName = PlayerProfile.clampName(horseName, fallback: "Morgan")
        profile.farmName = PlayerProfile.clampName(farmName, fallback: "Emerald Pasture", max: 24)
        profile.gender = gender
        profile.skin = skin
        profile.hair = hair
        profile.coat = coat
        profile.save()
        onDone(profile)
    }
}
