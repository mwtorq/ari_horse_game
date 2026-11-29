import SceneKit
import UIKit

/// Soft HT carriage-house accents at Mark’s equipment — wagon, shafts, wheel rack, harness pegs.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCarriageLook3D {

    static func applyAll(on root: SCNNode) {
        addParkedWagon(on: root)
        addWheelRack(on: root)
        addShaftStand(on: root)
        addHarnessPegs(on: root)
        addCarriageStep(on: root)
        addBlanketChest(on: root)
        addLanternHooks(on: root)
        addWhipRack(on: root)
        polishCarriageMaterials(on: root)
    }

    // MARK: - Wagon

    /// Soft parked ranch wagon.
    private static func addParkedWagon(on root: SCNNode) {
        if root.childNode(withName: "htParkedWagon", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htParkedWagon"
        let p = WorldCoords3D.place(.markEquipment)
        let wagon = GeometryKit3D.ranchWagon()
        wagon.position = SCNVector3(p.x + 3.0, 0, p.z - 2.0)
        group.addChildNode(wagon)
        root.addChildNode(group)
    }

    // MARK: - Wheel rack

    /// Soft spare wheel rack.
    private static func addWheelRack(on root: SCNNode) {
        if root.childNode(withName: "htWheelRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelRack"
        let p = WorldCoords3D.place(.markEquipment)
        let rack = GeometryKit3D.wheelRack()
        rack.position = SCNVector3(p.x - 2.5, 0, p.z + 1.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Shaft stand

    /// Soft carriage shaft stand.
    private static func addShaftStand(on root: SCNNode) {
        if root.childNode(withName: "htShaftStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShaftStand"
        let p = WorldCoords3D.place(.markEquipment)
        let stand = GeometryKit3D.shaftStand()
        stand.position = SCNVector3(p.x + 5.5, 0, p.z + 1.0)
        group.addChildNode(stand)
        root.addChildNode(group)
    }

    // MARK: - Harness pegs

    /// Soft harness / breeching peg rail.
    private static func addHarnessPegs(on root: SCNNode) {
        if root.childNode(withName: "htHarnessPegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHarnessPegs"
        let p = WorldCoords3D.place(.markEquipment)
        let pegs = GeometryKit3D.harnessPegRail()
        pegs.position = SCNVector3(p.x - 1.5, 1.5, p.z + 2.5)
        group.addChildNode(pegs)
        root.addChildNode(group)
    }

    // MARK: - Carriage step

    /// Soft mounting step for carriage.
    private static func addCarriageStep(on root: SCNNode) {
        if root.childNode(withName: "htCarriageStep", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCarriageStep"
        let p = WorldCoords3D.place(.markEquipment)
        let step = GeometryKit3D.mountingBlock()
        step.scale = SCNVector3(0.7, 0.7, 0.7)
        step.position = SCNVector3(p.x + 4.5, 0, p.z - 3.0)
        group.addChildNode(step)
        root.addChildNode(group)
    }

    // MARK: - Blanket chest

    /// Soft carriage blanket chest.
    private static func addBlanketChest(on root: SCNNode) {
        if root.childNode(withName: "htCarriageChest", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCarriageChest"
        let p = WorldCoords3D.place(.markEquipment)
        let chest = GeometryKit3D.tackTrunk()
        chest.position = SCNVector3(p.x + 1.0, 0, p.z + 2.0)
        group.addChildNode(chest)
        root.addChildNode(group)
    }

    // MARK: - Lantern hooks

    /// Soft carriage lantern hooks.
    private static func addLanternHooks(on root: SCNNode) {
        if root.childNode(withName: "htCarriageLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCarriageLanterns"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<2 {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + 2.5 + Float(i) * 1.5, 1.4, p.z - 0.5)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Whip rack

    /// Soft driving-whip rack.
    private static func addWhipRack(on root: SCNNode) {
        if root.childNode(withName: "htWhipRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWhipRack"
        let p = WorldCoords3D.place(.markEquipment)
        let rack = GeometryKit3D.whipRack()
        rack.position = SCNVector3(p.x - 3.0, 1.2, p.z + 0.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + leather harness — ranch neutrals, no chrome hubs.
    private static func polishCarriageMaterials(on root: SCNNode) {
        let names = [
            "htParkedWagon", "htWheelRack", "htShaftStand", "htHarnessPegs",
            "htCarriageStep", "htCarriageChest", "htCarriageLanterns", "htWhipRack",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("leather") || n.contains("harness") || n.contains("whip") {
                        mat.roughness.contents = NSNumber(value: 0.8)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("metal") || n.contains("hub") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
