import SpriteKit
import SwiftUI

@main
struct HorseGameApp: App {
    @State private var phase: AppPhase
    @State private var session: GameSession?

    init() {
        SimReadyMarker.clearAll()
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
                        WorldMapScreenshotHost(session: session)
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

/// 2D SpriteKit ranch host for `-StartScene worldmap` screenshots (until densify 3D map ships).
private struct WorldMapScreenshotHost: View {
    @ObservedObject var session: GameSession

    var body: some View {
        GeometryReader { geo in
            SpriteView(scene: makeScene(size: geo.size))
                .ignoresSafeArea()
                .onAppear {
                    // SpriteKit presents immediately; mark after a short settle.
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                        SimReadyMarker.mark("worldmap")
                    }
                }
        }
    }

    private func makeScene(size: CGSize) -> SKScene {
        let scene = GameScene(size: size, session: session)
        scene.scaleMode = .resizeFill
        return scene
    }
}
