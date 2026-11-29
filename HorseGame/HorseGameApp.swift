import SwiftUI

@main
struct HorseGameApp: App {
    @State private var phase: AppPhase
    @State private var session: GameSession?

    init() {
        SimReadyMarker.clearAll()
        // Isolation launches skip Soft/washer streaming — mark densify idle immediately
        // so CI can screenshot without waiting for a densify overlay that never starts.
        if DensifyGate.isOff {
            SimReadyMarker.markDensifyDone("any")
        }
        let start = Self.startSceneFromLaunchArgs()
        switch start {
        case .opening:
            let save = Self.bootstrapSave(skipStory: false)
            _session = State(initialValue: GameSession(save: save))
            _phase = State(initialValue: .opening)
        case .ranch:
            let save = Self.bootstrapSave(skipStory: true)
            _session = State(initialValue: GameSession(save: save))
            _phase = State(initialValue: .playing)
        case .worldmap:
            let save = Self.bootstrapSave(skipStory: true)
            _session = State(initialValue: GameSession(save: save))
            _phase = State(initialValue: .worldMap)
        case .none:
            _session = State(initialValue: nil)
            _phase = State(initialValue: .title)
        }
    }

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
                case .worldMap:
                    if let session {
                        WorldMap3DView(
                            session: session,
                            onTravel: { place in
                                session.pendingTravel = place
                                phase = .playing
                            },
                            onClose: { phase = .playing }
                        )
                        .statusBarHidden(true)
                    }
                }
            }
        }
    }

    /// `-StartScene opening|ranch|worldmap` (CI sim screenshots).
    private enum StartSceneArg: String {
        case opening, ranch, worldmap
    }

    private static func startSceneFromLaunchArgs() -> StartSceneArg? {
        let args = ProcessInfo.processInfo.arguments
        if let idx = args.firstIndex(of: "-StartScene"), args.index(after: idx) < args.endIndex {
            return StartSceneArg(rawValue: args[args.index(after: idx)].lowercased())
        }
        // Also accept -StartScene=opening
        for a in args {
            if a.hasPrefix("-StartScene="),
               let v = StartSceneArg(rawValue: String(a.dropFirst("-StartScene=".count)).lowercased()) {
                return v
            }
        }
        return nil
    }

    private static func bootstrapSave(skipStory: Bool) -> GameSave {
        GameSave.newGame(
            playerName: "Ari",
            horseName: "Morgan",
            farmName: "Emerald Pasture",
            look: .default,
            coat: .bay,
            tack: .english,
            skipStory: skipStory
        )
    }
}
