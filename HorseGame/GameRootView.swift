import SwiftUI
import SpriteKit

/// Hosts the SpriteKit pasture with a single long-lived scene (avoids rebuild jank on rotate).
struct GameRootView: View {
    let profile: PlayerProfile
    @State private var sceneHolder = SceneHolder()

    var body: some View {
        GeometryReader { geo in
            SpriteView(scene: sceneHolder.scene(size: geo.size, profile: profile))
                .ignoresSafeArea()
                .background(Color(red: 0.72, green: 0.88, blue: 0.98))
        }
    }
}

/// Keeps one GameScene alive across GeometryReader size churn.
final class SceneHolder {
    private var scene: GameScene?

    func scene(size: CGSize, profile: PlayerProfile) -> GameScene {
        if let scene {
            if scene.size != size {
                scene.size = size
            }
            return scene
        }
        let created = GameScene(size: size, profile: profile)
        created.scaleMode = .resizeFill
        scene = created
        return created
    }
}
