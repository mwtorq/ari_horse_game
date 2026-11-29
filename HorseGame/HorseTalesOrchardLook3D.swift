import SceneKit
import UIKit

/// Soft HT orchard accents — fruit trees puffs, ladders, baskets, blossom cards.
/// Sibling post-build only; never owns RanchSCNWorld densify or #43 biome configs.
enum HorseTalesOrchardLook3D {

    static func applyAll(on root: SCNNode) {
        addFruitTreePuffs(on: root)
        addPickingLadder(on: root)
        addHarvestBaskets(on: root)
        addBlossomPetalCards(on: root)
        addOrchardIrrigationRows(on: root)
        addFallenFruitScatter(on: root)
        addOrchardFenceSpur(on: root)
        polishOrchardMaterials(on: root)
    }

    // MARK: - Fruit canopy puffs

    /// Soft fruit canopy volumes — charming HT tree crowns (not egg capsules).
    private static func addFruitTreePuffs(on root: SCNNode) {
        if root.childNode(withName: "htOrchardCanopies", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardCanopies"
        let p = WorldCoords3D.place(.orchard)
        let mat = Materials3D.foliage(UIColor(red: 0.35, green: 0.58, blue: 0.32, alpha: 1))
        for i in 0..<9 {
            let canopy = GeometryKit3D.foliagePuff(radius: CGFloat(0.7 + Double(i % 3) * 0.15), material: mat)
            canopy.position = SCNVector3(
                p.x + Float(i % 3) * 3.2 - 3.2,
                1.8,
                p.z + Float(i / 3) * 3.0 - 3.0
            )
            // Soft trunk
            let trunk = GeometryKit3D.softCapsule(
                radius: 0.12,
                height: 1.8,
                material: Materials3D.bark()
            )
            trunk.position = SCNVector3(canopy.position.x, 0.9, canopy.position.z)
            trunk.name = "htOrchardTrunk-\(i)"
            group.addChildNode(trunk)
            group.addChildNode(canopy)
            // Soft fruit spheres
            for k in 0..<4 {
                let fruit = GeometryKit3D.orchardFruit(
                    color: k % 2 == 0
                        ? UIColor(red: 0.85, green: 0.25, blue: 0.22, alpha: 1)
                        : UIColor(red: 0.95, green: 0.75, blue: 0.25, alpha: 1)
                )
                let a = Float(k) / 4 * .pi * 2
                fruit.position = SCNVector3(
                    canopy.position.x + cos(a) * 0.45,
                    canopy.position.y - 0.2,
                    canopy.position.z + sin(a) * 0.45
                )
                group.addChildNode(fruit)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Ladder

    /// Soft picking ladder leaning on orchard row.
    private static func addPickingLadder(on root: SCNNode) {
        if root.childNode(withName: "htOrchardLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardLadder"
        let p = WorldCoords3D.place(.orchard)
        let ladder = GeometryKit3D.pickingLadder()
        ladder.position = SCNVector3(p.x + 1.5, 0, p.z - 1.0)
        ladder.eulerAngles.z = 0.25
        group.addChildNode(ladder)
        root.addChildNode(group)
    }

    // MARK: - Baskets

    /// Soft harvest baskets under trees.
    private static func addHarvestBaskets(on root: SCNNode) {
        if root.childNode(withName: "htHarvestBaskets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHarvestBaskets"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let basket = GeometryKit3D.harvestBasket()
            basket.position = SCNVector3(
                p.x + Float(i) * 1.5 - 3.0,
                0,
                p.z + 2.5 + Float(i % 2) * 0.4
            )
            group.addChildNode(basket)
        }
        root.addChildNode(group)
    }

    // MARK: - Blossoms

    /// Soft blossom petal cards in canopy air — HT spring charm.
    private static func addBlossomPetalCards(on root: SCNNode) {
        if root.childNode(withName: "htOrchardBlossoms", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardBlossoms"
        let p = WorldCoords3D.place(.orchard)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.blossomPetal
        mat.transparency = 0.7
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<14 {
            let petal = SCNNode(geometry: SCNPlane(width: 0.15, height: 0.18))
            petal.geometry?.firstMaterial = mat
            petal.position = SCNVector3(
                p.x + Float(i % 5) * 1.2 - 2.4,
                1.5 + Float(i % 4) * 0.4,
                p.z + Float(i / 5) * 1.5 - 1.5
            )
            petal.eulerAngles = SCNVector3(0.3, Float(i) * 0.5, 0.2)
            petal.castsShadow = false
            group.addChildNode(petal)
        }
        root.addChildNode(group)
    }

    // MARK: - Irrigation

    /// Soft irrigation ditch cards between orchard rows — bright HT water.
    private static func addOrchardIrrigationRows(on root: SCNNode) {
        if root.childNode(withName: "htOrchardIrrigation", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardIrrigation"
        let p = WorldCoords3D.place(.orchard)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.streamRibbon
        mat.transparency = 0.5
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<3 {
            let ditch = SCNNode(geometry: SCNPlane(width: 8.0, height: 0.45))
            ditch.geometry?.firstMaterial = mat
            ditch.eulerAngles.x = -.pi / 2
            ditch.position = SCNVector3(p.x, 0.03, p.z - 1.5 + Float(i) * 3.0)
            ditch.castsShadow = false
            group.addChildNode(ditch)
        }
        root.addChildNode(group)
    }

    // MARK: - Fallen fruit

    /// Soft fallen fruit on orchard floor.
    private static func addFallenFruitScatter(on root: SCNNode) {
        if root.childNode(withName: "htFallenFruit", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFallenFruit"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<12 {
            let fruit = GeometryKit3D.orchardFruit(
                color: UIColor(red: 0.8, green: 0.3, blue: 0.2, alpha: 1)
            )
            fruit.position = SCNVector3(
                p.x + Float(i % 6) * 1.1 - 2.5,
                0.06,
                p.z + Float(i / 6) * 1.4 - 0.5
            )
            fruit.eulerAngles.x = 0.4
            group.addChildNode(fruit)
        }
        root.addChildNode(group)
    }

    // MARK: - Fence spur

    /// Soft split-rail spur bordering orchard.
    private static func addOrchardFenceSpur(on root: SCNNode) {
        if root.childNode(withName: "htOrchardFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardFence"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let bay = GeometryKit3D.splitRailBay(width: 2.5)
            bay.position = SCNVector3(p.x - 5.5, 0, p.z + Float(i) * 2.5 - 3.5)
            bay.eulerAngles.y = .pi / 2
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishOrchardMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("orchard") || name.contains("fruit") || name.contains("blossom")
                || name.contains("basket") || name.contains("ladder") || name.contains("canopy") else { return }
            for mat in geo.materials {
                if name.contains("fruit") {
                    mat.roughness.contents = NSNumber(value: 0.55)
                    mat.metalness.contents = NSNumber(value: 0.05)
                } else if name.contains("foliage") || name.contains("canopy") {
                    mat.lightingModel = .lambert
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htFoliageMultiply
                    }
                } else {
                    mat.roughness.contents = NSNumber(value: 0.82)
                }
            }
        }
    }
}
