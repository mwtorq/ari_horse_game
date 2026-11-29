import SceneKit
import UIKit

/// Soft HT wagon-shop accents at Mark’s — wheel stand, axle rack, hub press, spokes, tar pot.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWagonShopLook3D {

    static func applyAll(on root: SCNNode) {
        addWheelStand(on: root)
        addAxleRack(on: root)
        addHubPress(on: root)
        addSpokeBundle(on: root)
        addTarPot(on: root)
        addRimClamp(on: root)
        addWagonJack(on: root)
        addLeatherApron(on: root)
        addFelloeStack(on: root)
        addGreaseBucket(on: root)
        addSpokeShave(on: root)
        addTireIron(on: root)
        polishWagonShopMaterials(on: root)
    }

    private static func addWheelStand(on root: SCNNode) {
        if root.childNode(withName: "htWheelStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelStand"
        let p = WorldCoords3D.place(.markEquipment)
        let stand = GeometryKit3D.wagonWheelStand()
        stand.position = SCNVector3(p.x + 5.0, 0, p.z + 3.0)
        group.addChildNode(stand); root.addChildNode(group)
    }

    private static func addAxleRack(on root: SCNNode) {
        if root.childNode(withName: "htAxleRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAxleRack"
        let p = WorldCoords3D.place(.markEquipment)
        let rack = GeometryKit3D.wagonAxleRack()
        rack.position = SCNVector3(p.x + 6.5, 0, p.z + 2.5)
        group.addChildNode(rack); root.addChildNode(group)
    }

    private static func addHubPress(on root: SCNNode) {
        if root.childNode(withName: "htHubPress", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHubPress"
        let p = WorldCoords3D.place(.markEquipment)
        let press = GeometryKit3D.wagonHubPress()
        press.position = SCNVector3(p.x + 4.5, 0, p.z + 4.0)
        group.addChildNode(press); root.addChildNode(group)
    }

    private static func addSpokeBundle(on root: SCNNode) {
        if root.childNode(withName: "htSpokeBundle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpokeBundle"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<3 {
            let bundle = GeometryKit3D.spokeBundle(index: i)
            bundle.position = SCNVector3(p.x + 5.5 + Float(i) * 0.4, 0, p.z + 4.5)
            group.addChildNode(bundle)
        }
        root.addChildNode(group)
    }

    private static func addTarPot(on root: SCNNode) {
        if root.childNode(withName: "htTarPot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTarPot"
        let p = WorldCoords3D.place(.markEquipment)
        let pot = GeometryKit3D.wagonTarPot()
        pot.position = SCNVector3(p.x + 3.8, 0, p.z + 3.5)
        group.addChildNode(pot); root.addChildNode(group)
    }

    private static func addRimClamp(on root: SCNNode) {
        if root.childNode(withName: "htRimClamp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRimClamp"
        let p = WorldCoords3D.place(.markEquipment)
        let clamp = GeometryKit3D.wagonRimClamp()
        clamp.position = SCNVector3(p.x + 4.0, 0.8, p.z + 3.2)
        group.addChildNode(clamp); root.addChildNode(group)
    }

    private static func addWagonJack(on root: SCNNode) {
        if root.childNode(withName: "htWagonJack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonJack"
        let p = WorldCoords3D.place(.markEquipment)
        let jack = GeometryKit3D.wagonLiftJack()
        jack.position = SCNVector3(p.x + 6.0, 0, p.z + 3.8)
        group.addChildNode(jack); root.addChildNode(group)
    }

    private static func addLeatherApron(on root: SCNNode) {
        if root.childNode(withName: "htWagonApron", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonApron"
        let p = WorldCoords3D.place(.markEquipment)
        let apron = GeometryKit3D.wagonLeatherApron()
        apron.position = SCNVector3(p.x + 5.2, 1.2, p.z + 2.2)
        group.addChildNode(apron); root.addChildNode(group)
    }

    private static func addFelloeStack(on root: SCNNode) {
        if root.childNode(withName: "htFelloeStack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFelloeStack"
        let p = WorldCoords3D.place(.markEquipment)
        let stack = GeometryKit3D.felloeStack()
        stack.position = SCNVector3(p.x + 7.0, 0, p.z + 3.5)
        group.addChildNode(stack); root.addChildNode(group)
    }

    private static func addGreaseBucket(on root: SCNNode) {
        if root.childNode(withName: "htGreaseBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGreaseBucket"
        let p = WorldCoords3D.place(.markEquipment)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.35, green: 0.32, blue: 0.28, alpha: 1)
        )
        bucket.position = SCNVector3(p.x + 4.2, 0, p.z + 2.5)
        group.addChildNode(bucket); root.addChildNode(group)
    }

    private static func addSpokeShave(on root: SCNNode) {
        if root.childNode(withName: "htSpokeShave", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpokeShave"
        let p = WorldCoords3D.place(.markEquipment)
        let shave = GeometryKit3D.spokeShaveTool()
        shave.position = SCNVector3(p.x + 5.0, 0.9, p.z + 3.5)
        group.addChildNode(shave); root.addChildNode(group)
    }

    private static func addTireIron(on root: SCNNode) {
        if root.childNode(withName: "htTireIron", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireIron"
        let p = WorldCoords3D.place(.markEquipment)
        let iron = GeometryKit3D.wagonTireIron()
        iron.position = SCNVector3(p.x + 5.8, 0, p.z + 2.8)
        group.addChildNode(iron); root.addChildNode(group)
    }

    private static func polishWagonShopMaterials(on root: SCNNode) {
        let names = [
            "htWheelStand", "htAxleRack", "htHubPress", "htSpokeBundle",
            "htTarPot", "htRimClamp", "htWagonJack", "htWagonApron",
            "htFelloeStack", "htGreaseBucket", "htSpokeShave", "htTireIron",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("iron") || n.contains("metal") || n.contains("hub") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.3)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.04)
                    }
                }
            }
        }
    }
}
