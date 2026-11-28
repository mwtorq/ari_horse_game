import SwiftUI

@main
struct HorseGameApp: App {
    @State private var phase: AppPhase = .title
    @State private var session: GameSession?

    var body: some Scene {
        WindowGroup {
            Group {
                switch phase {
                case .title:
                    TitleView(
                        onContinue: { save in
                            if save.introDone {
                                session = GameSession(save: save)
                                phase = .playing
                            } else {
                                session = GameSession(save: save)
                                phase = .opening
                            }
                        },
                        onNew: { phase = .creator }
                    )
                case .creator:
                    CreatorFlowView(
                        onCancel: { phase = .title },
                        onDone: { save in
                            session = GameSession(save: save)
                            phase = save.introDone ? .playing : .opening
                        }
                    )
                case .opening:
                    if let session {
                        OpeningNYCView(save: session.save) { updated in
                            session.save = updated
                            phase = .playing
                        }
                    }
                case .playing:
                    if let session {
                        GameRootView(session: session)
                            .statusBarHidden(true)
                    }
                }
            }
        }
    }
}
