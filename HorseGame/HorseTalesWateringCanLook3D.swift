import SceneKit
import UIKit

/// Soft HT WateringCan accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWateringCanLook3D {

    static func applyAll(on root: SCNNode) {
        addCanBody(on: root)
        addCanSpout(on: root)
        addCanHandle(on: root)
        addCanRose(on: root)
        addCanDrops(on: root)
        addCanPuddle(on: root)
        addCanFlowers(on: root)
        addCanPot(on: root)
        addCanSoil(on: root)
        addCanCloth(on: root)
        addCanBase(on: root)
        addCanShadow(on: root)
        polishWateringCanMaterials(on: root)
    }

    private static func addCanBody(on root: SCNNode) {
        if root.childNode(withName: "htCanBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanBody"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wateringCanBody()
        b.position = SCNVector3(p.x + 0.6, 0.18, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCanSpout(on root: SCNNode) {
        if root.childNode(withName: "htCanSpout", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanSpout"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.wateringCanSpout()
        s.position = SCNVector3(p.x + 0.75, 0.22, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCanHandle(on root: SCNNode) {
        if root.childNode(withName: "htCanHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanHandle"
        let p = WorldCoords3D.place(.frankGarden)
        let h = GeometryKit3D.wateringCanHandle()
        h.position = SCNVector3(p.x + 0.5, 0.25, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addCanRose(on root: SCNNode) {
        if root.childNode(withName: "htCanRose", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanRose"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.wateringCanRose()
        r.position = SCNVector3(p.x + 0.9, 0.15, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addCanDrops(on root: SCNNode) {
        if root.childNode(withName: "htCanDrops", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanDrops"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.wateringCanDrop(index: i)
            d.position = SCNVector3(p.x + 0.95, 0.05 + Float(i) * 0.04, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addCanPuddle(on root: SCNNode) {
        if root.childNode(withName: "htCanPuddle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanPuddle"
        let p = WorldCoords3D.place(.frankGarden)
        let p2 = GeometryKit3D.wateringCanPuddle()
        p2.position = SCNVector3(p.x + 0.95, 0.02, p.z + 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addCanFlowers(on root: SCNNode) {
        if root.childNode(withName: "htCanFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanFlowers"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let f = GeometryKit3D.wateringCanFlower(index: i)
            f.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.25, p.z + 0.65)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addCanPot(on root: SCNNode) {
        if root.childNode(withName: "htCanPot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanPot"
        let p = WorldCoords3D.place(.frankGarden)
        let pot = GeometryKit3D.wateringCanPot()
        pot.position = SCNVector3(p.x + 0.4, 0.12, p.z + 0.65)
        group.addChildNode(pot)
        root.addChildNode(group)
    }

    private static func addCanSoil(on root: SCNNode) {
        if root.childNode(withName: "htCanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.wateringCanSoil()
        s.position = SCNVector3(p.x + 0.4, 0.18, p.z + 0.65)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCanCloth(on root: SCNNode) {
        if root.childNode(withName: "htCanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.wateringCanCloth()
        c.position = SCNVector3(p.x + 0.6, 0.06, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCanBase(on root: SCNNode) {
        if root.childNode(withName: "htCanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wateringCanBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCanShadow(on root: SCNNode) {
        if root.childNode(withName: "htCanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.wateringCanShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWateringCanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
