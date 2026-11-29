import SceneKit
import UIKit

/// Shop / NPC hub look polish — ranch neutrals, HT soft materials.
/// Sibling accents only; does not rewrite RanchSCNWorld densify shop meshes.
enum HorseTalesShopLook3D {

    static func applyAll(on root: SCNNode) {
        polishShopFronts(on: root)
        addRosaStallBanners(on: root)
        addJuanNamePlaque(on: root)
        addMarkScubaCrate(on: root)
        addRayBoutiqueRack(on: root)
        addFrankSeedSacks(on: root)
        addJumpWingFlowers(on: root)
        addDressageLetterBases(on: root)
    }

    /// Soft wood + cream trim multiply on named shop nodes.
    private static func polishShopFronts(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("shop") || name.contains("boutique") || name.contains("treat")
                || name.contains("tack") || name.contains("equipment") || name.contains("rosa")
                || name.contains("juan") || name.contains("frank") || name.contains("ray")
                || name.contains("gary") || name.contains("mary") || name.contains("mark") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if name.contains("roof") || name.contains("shingle") {
                    mat.diffuse.contents = TextureFactory3D.shingles
                    mat.roughness.contents = NSNumber(value: 0.88)
                } else if name.contains("sign") || name.contains("trim") {
                    mat.diffuse.contents = RanchPalette.cream
                    mat.roughness.contents = NSNumber(value: 0.7)
                } else if mat.diffuse.contents is UIColor || mat.diffuse.contents == nil {
                    mat.diffuse.contents = TextureFactory3D.wood
                    mat.multiply.contents = RanchPalette.woodLight
                    mat.roughness.contents = NSNumber(value: 0.78)
                }
                mat.metalness.contents = NSNumber(value: 0.02)
            }
        }
    }

    /// Soft fabric banners at Rosa's — ranch neutrals (terracotta/navy).
    private static func addRosaStallBanners(on root: SCNNode) {
        if root.childNode(withName: "htRosaBanners", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRosaBanners"
        let p = WorldCoords3D.place(.rosaHorses)
        let colors = [
            RanchPalette.terracotta,
            UIColor(red: 0.14, green: 0.22, blue: 0.40, alpha: 1),
            RanchPalette.cream,
        ]
        for (i, color) in colors.enumerated() {
            let mat = Materials3D.fabric(color)
            mat.isDoubleSided = true
            let banner = GeometryKit3D.ribbonCard(width: 0.55, height: 0.9, material: mat)
            banner.position = SCNVector3(p.x + Float(i) * 0.7 - 0.7, 1.6, p.z + 1.2)
            banner.eulerAngles.y = 0.1
            banner.castsShadow = false
            group.addChildNode(banner)
        }
        root.addChildNode(group)
    }

    /// Soft wood plaque at Juan's breeding — cream lettering board.
    private static func addJuanNamePlaque(on root: SCNNode) {
        if root.childNode(withName: "htJuanPlaque", recursively: false) != nil { return }
        let p = WorldCoords3D.place(.juanBreeding)
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 0.55, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = SCNVector3(p.x, 1.5, p.z + 1.0)
        board.name = "htJuanPlaque"
        board.castsShadow = true
        let face = SCNNode(geometry: SCNPlane(width: 1.25, height: 0.4))
        face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        face.position = SCNVector3(0, 0, 0.05)
        board.addChildNode(face)
        root.addChildNode(board)
    }

    /// Soft equipment crate at Mark's — wood + rope (scuba-ready visual cue).
    private static func addMarkScubaCrate(on root: SCNNode) {
        if root.childNode(withName: "htMarkCrate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarkCrate"
        let p = WorldCoords3D.place(.markEquipment)
        let crate = SCNNode(geometry: SCNBox(width: 0.9, height: 0.55, length: 0.7, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood()
        crate.position = SCNVector3(p.x + 0.8, 0.28, p.z + 0.6)
        crate.castsShadow = true
        let rope = SCNNode(geometry: SCNTorus(ringRadius: 0.38, pipeRadius: 0.03))
        rope.geometry?.firstMaterial = Materials3D.rope()
        rope.eulerAngles.x = .pi / 2
        rope.position.y = 0.05
        crate.addChildNode(rope)
        // Soft blue tank accent (ranch-safe, not pink)
        let tank = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.55))
        tank.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.25, green: 0.45, blue: 0.62, alpha: 1), roughness: 0.4, metalness: 0.25)
        tank.position = SCNVector3(p.x + 1.4, 0.28, p.z + 0.5)
        tank.castsShadow = true
        group.addChildNode(crate)
        group.addChildNode(tank)
        root.addChildNode(group)
    }

    /// Soft clothing rack at Ray's boutique — wood posts + fabric hangers.
    private static func addRayBoutiqueRack(on root: SCNNode) {
        if root.childNode(withName: "htRayRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRayRack"
        let p = WorldCoords3D.place(.rayBoutique)
        let wood = Materials3D.wood()
        for xSign: Float in [-1, 1] {
            let post = GeometryKit3D.softCapsule(radius: 0.045, height: 1.6, material: wood)
            post.position = SCNVector3(p.x + xSign * 0.7, 0.8, p.z + 0.9)
            group.addChildNode(post)
        }
        let bar = SCNNode(geometry: SCNCapsule(capRadius: 0.035, height: 1.5))
        bar.geometry?.firstMaterial = wood
        bar.eulerAngles.z = .pi / 2
        bar.position = SCNVector3(p.x, 1.45, p.z + 0.9)
        group.addChildNode(bar)
        let fabrics: [UIColor] = [
            UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1),
            UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1),
            UIColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1),
            RanchPalette.cream,
        ]
        for (i, color) in fabrics.enumerated() {
            let hang = GeometryKit3D.ribbonCard(width: 0.28, height: 0.55, material: Materials3D.fabric(color))
            hang.position = SCNVector3(p.x + Float(i) * 0.35 - 0.55, 1.15, p.z + 0.9)
            hang.castsShadow = false
            group.addChildNode(hang)
        }
        root.addChildNode(group)
    }

    /// Soft seed sacks at Frank's — burlap-like hay texture.
    private static func addFrankSeedSacks(on root: SCNNode) {
        if root.childNode(withName: "htFrankSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFrankSacks"
        let p = WorldCoords3D.place(.frankGarden)
        let mat = Materials3D.hay()
        for i in 0..<5 {
            let sack = SCNNode(geometry: SCNSphere(radius: 0.22))
            (sack.geometry as? SCNSphere)?.segmentCount = 14
            sack.geometry?.firstMaterial = mat
            sack.scale = SCNVector3(1.1, 0.75, 0.9)
            sack.position = SCNVector3(
                p.x + Float(i % 3) * 0.45 - 0.45,
                0.16,
                p.z + Float(i / 3) * 0.5 - 0.2
            )
            sack.castsShadow = true
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    /// Soft flower boxes at jump wings — HT charm, not cuboid Minecraft.
    private static func addJumpWingFlowers(on root: SCNNode) {
        if root.childNode(withName: "htJumpFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpFlowers"
        let p = WorldCoords3D.place(.jumpArena)
        let pot = Materials3D.matte(UIColor(red: 0.50, green: 0.36, blue: 0.26, alpha: 1), roughness: 0.9)
        for xSign: Float in [-1, 1] {
            for i in 0..<3 {
                let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.28, length: 0.4, chamferRadius: 0.04))
                box.geometry?.firstMaterial = pot
                box.position = SCNVector3(p.x + xSign * 4.5, 0.14, p.z + Float(i) * 1.8 - 1.8)
                box.castsShadow = true
                let bush = GeometryKit3D.foliagePuff(radius: 0.28, material: Materials3D.foliage(RanchPalette.meadowLit))
                bush.position = SCNVector3(0, 0.28, 0)
                box.addChildNode(bush)
                let flower = GeometryKit3D.flowerTuft(scale: 0.9)
                flower.position = SCNVector3(0.05, 0.38, 0)
                box.addChildNode(flower)
                group.addChildNode(box)
            }
        }
        root.addChildNode(group)
    }

    /// Soft sand bases under dressage letters — dry arena sand.
    private static func addDressageLetterBases(on root: SCNNode) {
        if root.childNode(withName: "htDressageBases", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageBases"
        let p = WorldCoords3D.place(.dressageArena)
        let sand = Materials3D.sand()
        let letters = ["A", "B", "C", "E", "F", "H", "K", "M"]
        for (i, _) in letters.enumerated() {
            let a = Float(i) / Float(letters.count) * .pi * 2
            let base = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.08))
            base.geometry?.firstMaterial = sand
            base.position = SCNVector3(p.x + cos(a) * 5.5, 0.04, p.z + sin(a) * 3.2)
            base.castsShadow = false
            let post = GeometryKit3D.softCapsule(radius: 0.05, height: 0.9, material: Materials3D.wood())
            post.position.y = 0.5
            base.addChildNode(post)
            let plaque = SCNNode(geometry: SCNBox(width: 0.28, height: 0.28, length: 0.04, chamferRadius: 0.01))
            plaque.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.8)
            plaque.position = SCNVector3(0, 0.95, 0)
            base.addChildNode(plaque)
            group.addChildNode(base)
        }
        root.addChildNode(group)
    }
}
