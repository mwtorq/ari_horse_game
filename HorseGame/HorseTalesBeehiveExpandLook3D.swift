import SceneKit
import UIKit

/// Soft HT beehiveexpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeehiveExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addExtraHives(on: root)
        addSmoker(on: root)
        addVeil(on: root)
        addFrames(on: root)
        addExtractor(on: root)
        addJars(on: root)
        addBrush(on: root)
        addQueenCage(on: root)
        addWaterer(on: root)
        addPollenTrap(on: root)
        addStand(on: root)
        addWaxBlock(on: root)
        polishBeehiveExpandMaterials(on: root)


    }
    private static func addExtraHives(on root: SCNNode) {
        if root.childNode(withName: "htExtraHives", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htExtraHives"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let h = GeometryKit3D.expandBeehiveBox(index: i)
            h.position = SCNVector3(p.x - 5.0 + Float(i) * 1.0, 0, p.z + 5.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)


    }
    private static func addSmoker(on root: SCNNode) {
        if root.childNode(withName: "htBeeSmoker", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeSmoker"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.beeSmoker()
        s.position = SCNVector3(p.x - 4.5, 0, p.z + 4.2)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addVeil(on root: SCNNode) {
        if root.childNode(withName: "htBeeVeil", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeVeil"
        let p = WorldCoords3D.place(.frankGarden)
        let v = GeometryKit3D.beeKeeperVeil()
        v.position = SCNVector3(p.x - 3.8, 0, p.z + 4.5)
        group.addChildNode(v)
        root.addChildNode(group)


    }
    private static func addFrames(on root: SCNNode) {
        if root.childNode(withName: "htHoneyFrames", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoneyFrames"
        let p = WorldCoords3D.place(.frankGarden)
        let f = GeometryKit3D.honeyFrameRack()
        f.position = SCNVector3(p.x - 5.5, 0, p.z + 4.5)
        group.addChildNode(f)
        root.addChildNode(group)


    }
    private static func addExtractor(on root: SCNNode) {
        if root.childNode(withName: "htExtractor", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htExtractor"
        let p = WorldCoords3D.place(.frankGarden)
        let e = GeometryKit3D.honeyExtractor()
        e.position = SCNVector3(p.x - 6.0, 0, p.z + 5.5)
        group.addChildNode(e)
        root.addChildNode(group)


    }
    private static func addJars(on root: SCNNode) {
        if root.childNode(withName: "htHoneyJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoneyJars"
        let p = WorldCoords3D.place(.frankGarden)
        let j = GeometryKit3D.honeyJarShelf()
        j.position = SCNVector3(p.x - 4.0, 0.9, p.z + 5.5)
        group.addChildNode(j)
        root.addChildNode(group)


    }
    private static func addBrush(on root: SCNNode) {
        if root.childNode(withName: "htBeeBrush", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeBrush"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.beeBrush()
        b.position = SCNVector3(p.x - 4.2, 0.85, p.z + 4.3)
        group.addChildNode(b)
        root.addChildNode(group)


    }
    private static func addQueenCage(on root: SCNNode) {
        if root.childNode(withName: "htQueenCage", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htQueenCage"
        let p = WorldCoords3D.place(.frankGarden)
        let q = GeometryKit3D.queenCage()
        q.position = SCNVector3(p.x - 3.5, 0.9, p.z + 5.0)
        group.addChildNode(q)
        root.addChildNode(group)


    }
    private static func addWaterer(on root: SCNNode) {
        if root.childNode(withName: "htBeeWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeWater"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.beeWaterDish()
        w.position = SCNVector3(p.x - 5.2, 0, p.z + 5.8)
        group.addChildNode(w)
        root.addChildNode(group)


    }
    private static func addPollenTrap(on root: SCNNode) {
        if root.childNode(withName: "htPollenTrap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPollenTrap"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.pollenTrap()
        t.position = SCNVector3(p.x - 4.8, 0.4, p.z + 5.0)
        group.addChildNode(t)
        root.addChildNode(group)


    }
    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htHiveStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHiveStand"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.hiveStandPlatform()
        s.position = SCNVector3(p.x - 5.0, 0, p.z + 5.0)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addWaxBlock(on root: SCNNode) {
        if root.childNode(withName: "htWaxBlock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaxBlock"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.beeswaxBlock()
        w.position = SCNVector3(p.x - 3.6, 0, p.z + 5.3)
        group.addChildNode(w)
        root.addChildNode(group)


    }
    private static func polishBeehiveExpandMaterials(on root: SCNNode) {
        let names = [
            "htExtraHives", "htBeeSmoker", "htBeeVeil", "htHoneyFrames",
            "htExtractor", "htHoneyJars", "htBeeBrush", "htQueenCage",
            "htBeeWater", "htPollenTrap", "htHiveStand", "htWaxBlock",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
