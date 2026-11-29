import SceneKit
import UIKit

/// Soft HT water accents — bright stream blues, foam, wet sand edges; never pond-green ground.
/// Sibling post-build only; does not own RanchSCNWorld densify water meshes.
enum HorseTalesWaterLook3D {

    static func applyAll(on root: SCNNode) {
        addWellFoamRing(on: root)
        addBeachWetSandEdge(on: root)
        addPondLilyPads(on: root)
        addStreamRibbonCards(on: root)
        addWashRackPuddleCards(on: root)
        addOrchardIrrigationDish(on: root)
        addBeachDriftFoam(on: root)
        polishWaterMaterials(on: root)
    }

    // MARK: - Well foam

    /// Soft bright foam cards around well — HT contained water read.
    private static func addWellFoamRing(on root: SCNNode) {
        if root.childNode(withName: "htWellFoam", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellFoam"
        let p = WorldCoords3D.place(.well)
        let mat = foamMaterial()
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let card = GeometryKit3D.foamCard(width: 0.55, height: 0.28, material: mat)
            card.position = SCNVector3(p.x + cos(a) * 1.15, 0.08, p.z + sin(a) * 1.15)
            card.eulerAngles.y = a
            group.addChildNode(card)
        }
        // Soft water disc inside well ring
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.75, height: 0.04))
        disc.geometry?.firstMaterial = Materials3D.water()
        disc.position = SCNVector3(p.x, 0.06, p.z)
        disc.name = "htWellWaterDisc"
        disc.castsShadow = false
        group.addChildNode(disc)
        root.addChildNode(group)
    }

    // MARK: - Beach wet sand

    /// Soft wet-sand ribbon along beach — cool damp edge, never green turf.
    private static func addBeachWetSandEdge(on root: SCNNode) {
        if root.childNode(withName: "htBeachWetSand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachWetSand"
        let p = WorldCoords3D.place(.beach)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.wetSand
        mat.roughness.contents = NSNumber(value: 0.55)
        mat.metalness.contents = NSNumber(value: 0.05)
        mat.multiply.contents = UIColor(red: 0.85, green: 0.88, blue: 0.92, alpha: 1)
        for i in 0..<6 {
            let strip = SCNNode(geometry: SCNPlane(width: 4.5, height: 1.2))
            strip.geometry?.firstMaterial = mat
            strip.eulerAngles.x = -.pi / 2
            strip.position = SCNVector3(p.x + Float(i) * 3.8 - 9.0, 0.03, p.z + 2.5 + Float(i % 2) * 0.4)
            strip.castsShadow = false
            strip.name = "htWetSand-\(i)"
            group.addChildNode(strip)
        }
        root.addChildNode(group)
    }

    // MARK: - Pond lily pads

    /// Soft lily pads near well/pond — HT charm, flat discs with cool green (not blocky).
    private static func addPondLilyPads(on root: SCNNode) {
        if root.childNode(withName: "htLilyPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLilyPads"
        let p = WorldCoords3D.place(.well)
        for i in 0..<7 {
            let pad = GeometryKit3D.lilyPad(radius: CGFloat(0.22 + Double(i % 3) * 0.06))
            let a = Float(i) / 7 * .pi * 2 + 0.4
            pad.position = SCNVector3(p.x + cos(a) * 1.6, 0.09, p.z + sin(a) * 1.6)
            pad.eulerAngles.y = Float(i) * 0.7
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Stream ribbons

    /// Soft stream ribbon cards meadow→well — bright HT water path cue.
    private static func addStreamRibbonCards(on root: SCNNode) {
        if root.childNode(withName: "htStreamRibbons", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStreamRibbons"
        let a = WorldCoords3D.place(.wildMeadow)
        let b = WorldCoords3D.place(.well)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.streamRibbon
        mat.transparency = 0.55
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .alpha
        for i in 0..<7 {
            let t = 0.15 + Float(i) * 0.12
            let card = SCNNode(geometry: SCNPlane(width: 2.2, height: 0.7))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                a.x + (b.x - a.x) * t,
                0.04,
                a.z + (b.z - a.z) * t
            )
            card.eulerAngles.y = atan2(b.x - a.x, b.z - a.z)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Wash rack puddles

    /// Soft contained puddle cards at wash rack — bright blue, never green ground stain.
    private static func addWashRackPuddleCards(on root: SCNNode) {
        if root.childNode(withName: "htWashPuddles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashPuddles"
        let p = WorldCoords3D.place(.washRack)
        let mat = SCNMaterial()
        mat.lightingModel = .physicallyBased
        mat.diffuse.contents = TextureFactory3D.foamRipple
        mat.roughness.contents = NSNumber(value: 0.2)
        mat.metalness.contents = NSNumber(value: 0.3)
        mat.transparency = 0.45
        mat.writesToDepthBuffer = false
        for i in 0..<5 {
            let puddle = SCNNode(geometry: SCNPlane(width: CGFloat(0.6 + Double(i % 3) * 0.2), height: CGFloat(0.4 + Double(i % 2) * 0.15)))
            puddle.geometry?.firstMaterial = mat
            puddle.eulerAngles.x = -.pi / 2
            puddle.position = SCNVector3(
                p.x + Float(i % 3) * 0.7 - 0.7,
                0.025,
                p.z + Float(i / 3) * 0.8 - 0.4
            )
            puddle.eulerAngles.y = Float(i) * 0.5
            puddle.castsShadow = false
            group.addChildNode(puddle)
        }
        root.addChildNode(group)
    }

    // MARK: - Orchard irrigation

    /// Soft shallow irrigation dish near orchard — contained HT water vessel.
    private static func addOrchardIrrigationDish(on root: SCNNode) {
        if root.childNode(withName: "htOrchardDish", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardDish"
        let p = WorldCoords3D.place(.orchard)
        let trough = GeometryKit3D.waterTrough(width: 1.1)
        trough.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(trough)
        let foam = GeometryKit3D.foamCard(width: 0.9, height: 0.25, material: foamMaterial())
        foam.position = SCNVector3(p.x + 2.5, 0.32, p.z - 1.5)
        foam.eulerAngles.x = -.pi / 2
        group.addChildNode(foam)
        root.addChildNode(group)
    }

    // MARK: - Beach drift foam

    /// Soft foam lines at beach surf — painterly white crescents.
    private static func addBeachDriftFoam(on root: SCNNode) {
        if root.childNode(withName: "htBeachFoam", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachFoam"
        let p = WorldCoords3D.place(.beach)
        let mat = foamMaterial()
        for i in 0..<9 {
            let card = GeometryKit3D.foamCard(width: CGFloat(1.2 + Double(i % 3) * 0.4), height: 0.35, material: mat)
            card.position = SCNVector3(
                p.x + Float(i) * 2.2 - 8.0,
                0.06,
                p.z + 3.2 + sin(Float(i)) * 0.4
            )
            card.eulerAngles.x = -.pi / 2
            card.eulerAngles.y = 0.1 * Float(i % 4)
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Bright HT water materials — cool blue, soft foam multiply; ban green wet ground.
    private static func polishWaterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("water") || name.contains("pond") || name.contains("foam")
                || name.contains("puddle") || name.contains("stream") || name.contains("well") else { return }
            for mat in geo.materials {
                if name.contains("foam") {
                    mat.lightingModel = .constant
                    if mat.diffuse.contents == nil {
                        mat.diffuse.contents = TextureFactory3D.foamRipple
                    }
                    mat.transparency = min(mat.transparency == 1 ? 0.6 : mat.transparency, 0.75)
                    mat.writesToDepthBuffer = false
                } else if name.contains("water") || name.contains("pond") || name.contains("stream") {
                    mat.lightingModel = .physicallyBased
                    mat.diffuse.contents = RanchPalette.water
                    mat.roughness.contents = NSNumber(value: 0.16)
                    mat.metalness.contents = NSNumber(value: 0.35)
                    mat.transparency = 0.68
                    // Explicit cool blue multiply — never pond-green
                    mat.multiply.contents = UIColor(red: 0.75, green: 0.90, blue: 1.0, alpha: 1)
                }
            }
        }
    }

    private static func foamMaterial() -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .constant
        m.diffuse.contents = TextureFactory3D.foamRipple
        m.transparency = 0.62
        m.isDoubleSided = true
        m.writesToDepthBuffer = false
        m.blendMode = .alpha
        return m
    }
}
