import SceneKit
import UIKit

/// Soft HT atmosphere accents — haze ribbons, distant ridges, sun disc, petal motes.
/// Sibling post-build only; never owns RanchSCNWorld densify geometry.
enum HorseTalesAtmosphereLook3D {

    static func applyAll(on root: SCNNode) {
        addHorizonHazeRibbons(on: root)
        addDistantRidgeSilhouettes(on: root)
        addSoftSunDisc(on: root)
        addMeadowPetalMotes(on: root)
        addArenaDustMotes(on: root)
        addSoftGodRayCards(on: root)
        addPorchWarmGlow(on: root)
        addBirdFlockCards(on: root)
        polishFogProxyMaterials(on: root)
    }

    // MARK: - Horizon haze

    /// Soft cool haze ribbons at far meadow edge — painterly depth, never fog black.
    private static func addHorizonHazeRibbons(on root: SCNNode) {
        if root.childNode(withName: "htHorizonHaze", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHorizonHaze"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.hazeRibbon
        mat.transparency = 0.55
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .alpha
        for i in 0..<6 {
            let plane = SCNPlane(width: 48, height: 6 + CGFloat(i % 3))
            let n = SCNNode(geometry: plane)
            n.geometry?.firstMaterial = mat
            n.position = SCNVector3(
                Float(i % 3) * 22 - 22,
                4.5 + Float(i) * 0.6,
                -72 - Float(i) * 4
            )
            n.eulerAngles.x = -0.08
            n.castsShadow = false
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    // MARK: - Distant ridges

    /// Soft silhouette hills beyond playable ranch — HT postcard depth.
    private static func addDistantRidgeSilhouettes(on root: SCNNode) {
        if root.childNode(withName: "htDistantRidges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDistantRidges"
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.ridgeSilhouette
        mat.multiply.contents = RanchPalette.htFoliageMultiply
        mat.roughness.contents = NSNumber(value: 0.98)
        mat.metalness.contents = NSNumber(value: 0.0)
        mat.isDoubleSided = true
        for i in 0..<5 {
            let mound = GeometryKit3D.hillMound(
                radius: CGFloat(10 + i * 3),
                heightScale: Float(0.28 + Float(i % 2) * 0.08),
                material: mat
            )
            mound.position = SCNVector3(
                Float(i) * 28 - 56,
                -0.4,
                -95 - Float(i % 2) * 8
            )
            mound.castsShadow = false
            group.addChildNode(mound)
        }
        root.addChildNode(group)
    }

    // MARK: - Soft sun disc

    /// Bright soft sun disc in sky — no lens-flare chrome.
    private static func addSoftSunDisc(on root: SCNNode) {
        if root.childNode(withName: "htSunDisc", recursively: false) != nil { return }
        let disc = SCNNode(geometry: SCNPlane(width: 14, height: 14))
        disc.name = "htSunDisc"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.sunDisc
        mat.transparency = 0.85
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .add
        disc.geometry?.firstMaterial = mat
        disc.position = SCNVector3(40, 55, -60)
        disc.eulerAngles.x = -0.35
        disc.castsShadow = false
        root.addChildNode(disc)
    }

    // MARK: - Meadow petal motes

    /// Soft floating petal/seed cards near meadow — HT charm motion proxies.
    private static func addMeadowPetalMotes(on root: SCNNode) {
        if root.childNode(withName: "htPetalMotes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPetalMotes"
        let p = WorldCoords3D.place(.pasture)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.petalMote
        mat.transparency = 0.7
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<12 {
            let card = SCNNode(geometry: SCNPlane(width: 0.18, height: 0.22))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(
                p.x + Float(i % 4) * 1.4 - 2.0,
                1.2 + Float(i % 5) * 0.35,
                p.z + Float(i / 4) * 1.6 - 1.5
            )
            card.eulerAngles = SCNVector3(0.2, Float(i) * 0.5, 0.15)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Arena dust

    /// Soft dry dust motes above arena — never wet pond haze.
    private static func addArenaDustMotes(on root: SCNNode) {
        if root.childNode(withName: "htArenaDustMotes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaDustMotes"
        let p = WorldCoords3D.place(.barrelArena)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.dustMote
        mat.transparency = 0.45
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<10 {
            let card = SCNNode(geometry: SCNPlane(width: 0.55, height: 0.4))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(
                p.x + Float(i % 5) * 1.8 - 3.5,
                0.6 + Float(i % 3) * 0.25,
                p.z + Float(i / 5) * 2.2 - 1.0
            )
            card.eulerAngles.y = Float(i) * 0.4
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Soft god rays

    /// Soft diagonal light shafts near barn — painterly, not volumetric fog tech demo.
    private static func addSoftGodRayCards(on root: SCNNode) {
        if root.childNode(withName: "htGodRays", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGodRays"
        let p = WorldCoords3D.place(.barn)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.godRayShaft
        mat.transparency = 0.28
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .add
        for i in 0..<4 {
            let shaft = SCNNode(geometry: SCNPlane(width: 2.2, height: 9.0))
            shaft.geometry?.firstMaterial = mat
            shaft.position = SCNVector3(p.x + Float(i) * 1.5 - 2.0, 5.5, p.z + 3.0)
            shaft.eulerAngles = SCNVector3(0.55, 0.15, Float(i) * 0.08 - 0.12)
            shaft.castsShadow = false
            group.addChildNode(shaft)
        }
        root.addChildNode(group)
    }

    // MARK: - Porch warm glow

    /// Soft warm omni proxies near house porch — HT golden hour read without HDR bloom spam.
    private static func addPorchWarmGlow(on root: SCNNode) {
        if root.childNode(withName: "htPorchGlow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPorchGlow"
        let p = WorldCoords3D.place(.house)
        let glow = SCNNode()
        glow.light = SCNLight()
        glow.light?.type = .omni
        glow.light?.color = RanchPalette.htWarmBounce
        glow.light?.intensity = 280
        glow.light?.attenuationStartDistance = 1.5
        glow.light?.attenuationEndDistance = 14
        glow.position = SCNVector3(p.x + 1.2, 2.4, p.z + 2.0)
        group.addChildNode(glow)
        let card = SCNNode(geometry: SCNPlane(width: 1.6, height: 1.6))
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.warmGlowDisc
        mat.transparency = 0.5
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .add
        card.geometry?.firstMaterial = mat
        card.position = SCNVector3(p.x + 1.2, 2.2, p.z + 2.05)
        card.castsShadow = false
        group.addChildNode(card)
        root.addChildNode(group)
    }

    // MARK: - Bird flock cards

    /// Distant soft bird silhouettes — cheap depth cue, ranch sky life.
    private static func addBirdFlockCards(on root: SCNNode) {
        if root.childNode(withName: "htBirdFlock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBirdFlock"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.birdSilhouette
        mat.transparency = 0.65
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<8 {
            let bird = SCNNode(geometry: SCNPlane(width: 0.9, height: 0.45))
            bird.geometry?.firstMaterial = mat
            bird.position = SCNVector3(
                Float(i) * 6 - 18,
                22 + Float(i % 3) * 1.5,
                -40 - Float(i % 4) * 3
            )
            bird.eulerAngles.y = 0.3
            bird.castsShadow = false
            group.addChildNode(bird)
        }
        root.addChildNode(group)
    }

    // MARK: - Material polish

    /// Soften any existing fog/haze proxy materials — cool emerald, never gray sludge.
    private static func polishFogProxyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("haze") || name.contains("fog") || name.contains("mist") || name.contains("cloud") else { return }
            for mat in geo.materials {
                mat.lightingModel = .constant
                if mat.multiply.contents == nil {
                    mat.multiply.contents = RanchPalette.htHaze
                }
                mat.writesToDepthBuffer = false
            }
        }
    }
}
