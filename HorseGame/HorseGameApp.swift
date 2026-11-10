import SwiftUI
import SpriteKit

@main
struct HorseGameApp: App {
    var body: some Scene {
        WindowGroup {
            GeometryReader { geometry in
                SpriteView(scene: makeScene(size: geometry.size))
                    .ignoresSafeArea()
            }
        }
    }

    private func makeScene(size: CGSize) -> GameScene {
        let scene = GameScene(size: size)
        scene.scaleMode = .resizeFill
        return scene
    }
}
