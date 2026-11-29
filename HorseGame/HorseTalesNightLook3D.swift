import SceneKit
import UIKit

/// Soft HT evening / night accents — path lanterns, barn flood, star cards, window glow.
/// Sibling post-build only; retunes lighting without owning RanchSCNWorld densify.
enum HorseTalesNightLook3D {

    static func applyAll(on root: SCNNode) {
        addPathLanterns(on: root)
        addBarnFloodWarm(on: root)
        addWindowGlowCards(on: root)
        addStarFieldCards(on: root)
        addCampfireRing(on: root)
        addMoonDisc(on: root)
        addFireflyMotes(on: root)
        polishNightMaterials(on: root)
    }

    // MARK: - Path lanterns

    /// Soft path lantern posts house→barn — warm HT evening cue.
    private static func addPathLanterns(on root: SCNNode) {
        if root.childNode(withName: "htPathLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPathLanterns"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let t = 0.15 + Float(i) * 0.18
            let post = GeometryKit3D.townLampPost()
            post.position = SCNVector3(
                a.x + (b.x - a.x) * t + 1.5,
                0,
                a.z + (b.z - a.z) * t
            )
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Barn flood

    /// Soft warm barn exterior flood omni.
    private static func addBarnFloodWarm(on root: SCNNode) {
        if root.childNode(withName: "htBarnFlood", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnFlood"
        let p = WorldCoords3D.place(.barn)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = RanchPalette.htWarmBounce
        light.light?.intensity = 420
        light.light?.attenuationStartDistance = 2
        light.light?.attenuationEndDistance = 28
        light.position = SCNVector3(p.x, 5.5, p.z + 4.0)
        group.addChildNode(light)
        let card = SCNNode(geometry: SCNPlane(width: 2.5, height: 2.5))
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.warmGlowDisc
        mat.transparency = 0.4
        mat.blendMode = .add
        mat.writesToDepthBuffer = false
        card.geometry?.firstMaterial = mat
        card.position = SCNVector3(p.x, 5.3, p.z + 4.1)
        card.castsShadow = false
        group.addChildNode(card)
        root.addChildNode(group)
    }

    // MARK: - Window glow

    /// Soft warm window glow cards on house + barn.
    private static func addWindowGlowCards(on root: SCNNode) {
        if root.childNode(withName: "htWindowGlows", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWindowGlows"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.windowGlow
        mat.transparency = 0.55
        mat.blendMode = .add
        mat.writesToDepthBuffer = false
        for place in [WorldPlace.house, .barn] {
            let p = WorldCoords3D.place(place)
            for i in 0..<3 {
                let glow = SCNNode(geometry: SCNPlane(width: 0.7, height: 0.9))
                glow.geometry?.firstMaterial = mat
                glow.position = SCNVector3(p.x + Float(i) * 1.2 - 1.2, place == .house ? 1.6 : 2.2, p.z + 3.3)
                glow.castsShadow = false
                group.addChildNode(glow)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Stars

    /// Soft distant star field cards — painterly night sky cue.
    private static func addStarFieldCards(on root: SCNNode) {
        if root.childNode(withName: "htStarField", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStarField"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.starField
        mat.transparency = 0.7
        mat.blendMode = .add
        mat.writesToDepthBuffer = false
        for i in 0..<6 {
            let card = SCNNode(geometry: SCNPlane(width: 40, height: 25))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(Float(i % 3) * 50 - 50, 55 + Float(i / 3) * 10, -80)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Campfire

    /// Soft campfire ring near meadow edge — warm glow + logs.
    private static func addCampfireRing(on root: SCNNode) {
        if root.childNode(withName: "htCampfire", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampfire"
        let p = WorldCoords3D.place(.wildMeadow)
        let fire = GeometryKit3D.campfire()
        fire.position = SCNVector3(p.x + 6.0, 0, p.z + 5.0)
        group.addChildNode(fire)
        root.addChildNode(group)
    }

    // MARK: - Moon

    /// Soft moon disc in sky — cool cream, never chrome flare.
    private static func addMoonDisc(on root: SCNNode) {
        if root.childNode(withName: "htMoonDisc", recursively: false) != nil { return }
        let disc = SCNNode(geometry: SCNPlane(width: 10, height: 10))
        disc.name = "htMoonDisc"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.moonDisc
        mat.transparency = 0.85
        mat.blendMode = .add
        mat.writesToDepthBuffer = false
        disc.geometry?.firstMaterial = mat
        disc.position = SCNVector3(-35, 50, -55)
        disc.castsShadow = false
        root.addChildNode(disc)
    }

    // MARK: - Fireflies

    /// Soft firefly mote cards near meadow / orchard.
    private static func addFireflyMotes(on root: SCNNode) {
        if root.childNode(withName: "htFireflies", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFireflies"
        let p = WorldCoords3D.place(.orchard)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.firefly
        mat.transparency = 0.7
        mat.blendMode = .add
        mat.writesToDepthBuffer = false
        for i in 0..<14 {
            let mote = SCNNode(geometry: SCNPlane(width: 0.12, height: 0.12))
            mote.geometry?.firstMaterial = mat
            mote.position = SCNVector3(
                p.x + Float(i % 5) * 1.5 - 3.0,
                0.8 + Float(i % 4) * 0.4,
                p.z + Float(i / 5) * 1.8 - 1.5
            )
            mote.castsShadow = false
            group.addChildNode(mote)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishNightMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("lantern") || name.contains("glow") || name.contains("star")
                || name.contains("moon") || name.contains("fire") || name.contains("flood") else { return }
            for mat in geo.materials {
                mat.writesToDepthBuffer = false
                if name.contains("fire") || name.contains("glow") || name.contains("lantern") {
                    mat.blendMode = .add
                }
            }
        }
    }
}
