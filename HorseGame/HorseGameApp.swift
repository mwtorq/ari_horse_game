import SwiftUI

@main
struct HorseGameApp: App {
    @State private var profile: PlayerProfile? = PlayerProfile.load()

    var body: some Scene {
        WindowGroup {
            Group {
                if let profile {
                    GameRootView(profile: profile)
                        .statusBarHidden(true)
                } else {
                    OnboardingView { created in
                        profile = created
                    }
                }
            }
        }
    }
}
