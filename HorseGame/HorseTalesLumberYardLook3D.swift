import SceneKit
import UIKit

/// Soft HT lumber-yard accents at forest — sawbuck, plank stacks, stump, axe rack, mill cart.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLumberYardLook3D {

    static func applyAll(on root: SCNNode) {
        addSawbuck(on: root)
        addPlankStacks(on: root)
        addChoppingStump(on: root)
        addAxeRack(on: root)
        addLogCart(on: root)
        addSawdustPile(on: root)
        addMeasuringStick(on: root)
        addTimberCradle(on: root)
        polishLumberYardMaterials(on: root)
    }

    // MARK: - Sawbuck

    /// Soft sawbuck for bucking logs.
    private static func addSawbuck(on root: SCNNode) {
        if root.childNode(withName: "htSawbuck", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSawbuck"
        let p = WorldCoords3D.place(.forest)
        let buck = GeometryKit3D.sawbuck()
        buck.position = SCNVector3(p.x + 6.0, 0, p.z - 5.0)
        group.addChildNode(buck)
        root.addChildNode(group)
    }

    // MARK: - Plank stacks

    /// Soft plank / board stacks.
    private static func addPlankStacks(on root: SCNNode) {
        if root.childNode(withName: "htPlankStacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPlankStacks"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let stack = GeometryKit3D.plankStack(count: 5 + i)
            stack.position = SCNVector3(p.x + 8.0 + Float(i) * 1.8, 0, p.z - 4.0)
            group.addChildNode(stack)
        }
        root.addChildNode(group)
    }

    // MARK: - Stump

    /// Soft chopping stump.
    private static func addChoppingStump(on root: SCNNode) {
        if root.childNode(withName: "htChopStump", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChopStump"
        let p = WorldCoords3D.place(.forest)
        let stump = GeometryKit3D.treeStump()
        stump.position = SCNVector3(p.x + 5.0, 0, p.z - 3.5)
        group.addChildNode(stump)
        root.addChildNode(group)
    }

    // MARK: - Axe rack

    /// Soft axe / maul rack.
    private static func addAxeRack(on root: SCNNode) {
        if root.childNode(withName: "htAxeRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAxeRack"
        let p = WorldCoords3D.place(.forest)
        let rack = GeometryKit3D.axeRack()
        rack.position = SCNVector3(p.x + 4.5, 0, p.z - 5.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Log cart

    /// Soft timber mill cart.
    private static func addLogCart(on root: SCNNode) {
        if root.childNode(withName: "htLogCart", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLogCart"
        let p = WorldCoords3D.place(.forest)
        let cart = GeometryKit3D.logCart()
        cart.position = SCNVector3(p.x + 7.0, 0, p.z - 6.5)
        group.addChildNode(cart)
        root.addChildNode(group)
    }

    // MARK: - Sawdust

    /// Soft sawdust pile.
    private static func addSawdustPile(on root: SCNNode) {
        if root.childNode(withName: "htSawdustPile", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSawdustPile"
        let p = WorldCoords3D.place(.forest)
        let pile = GeometryKit3D.hillMound(radius: 1.2, heightScale: 0.35)
        pile.position = SCNVector3(p.x + 9.5, 0, p.z - 6.0)
        // Tint as sawdust
        pile.enumerateChildNodes { child, _ in
            guard let geo = child.geometry else { return }
            for mat in geo.materials {
                mat.diffuse.contents = TextureFactory3D.sawdust
                mat.roughness.contents = NSNumber(value: 0.98)
            }
        }
        group.addChildNode(pile)
        root.addChildNode(group)
    }

    // MARK: - Measuring stick

    /// Soft lumber measuring stick.
    private static func addMeasuringStick(on root: SCNNode) {
        if root.childNode(withName: "htMeasureStick", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeasureStick"
        let p = WorldCoords3D.place(.forest)
        let stick = GeometryKit3D.measuringStick()
        stick.position = SCNVector3(p.x + 5.5, 0, p.z - 4.5)
        group.addChildNode(stick)
        root.addChildNode(group)
    }

    // MARK: - Timber cradle

    /// Soft timber cradle for round logs.
    private static func addTimberCradle(on root: SCNNode) {
        if root.childNode(withName: "htTimberCradle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTimberCradle"
        let p = WorldCoords3D.place(.forest)
        let cradle = GeometryKit3D.timberCradle()
        cradle.position = SCNVector3(p.x + 10.5, 0, p.z - 5.0)
        group.addChildNode(cradle)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft bark + dry plank wood — ranch neutrals.
    private static func polishLumberYardMaterials(on root: SCNNode) {
        let names = [
            "htSawbuck", "htPlankStacks", "htChopStump", "htAxeRack",
            "htLogCart", "htSawdustPile", "htMeasureStick", "htTimberCradle",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("axe") || n.contains("blade") {
                        mat.roughness.contents = NSNumber(value: 0.45)
                        mat.metalness.contents = NSNumber(value: 0.5)
                    } else if n.contains("sawdust") || n.contains("dust") {
                        mat.roughness.contents = NSNumber(value: 0.98)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
