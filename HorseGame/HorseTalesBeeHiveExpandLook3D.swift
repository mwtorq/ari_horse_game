import SceneKit
import UIKit

/// Soft HT bee hive expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeeHiveExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addBoxes(on: root)
        addLid(on: root)
        addFrames(on: root)
        addStand(on: root)
        addVeil(on: root)
        addSmoker(on: root)
        addHoney(on: root)
        addBees(on: root)
        addFlowers(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishBeeHiveExpandMaterials(on: root)
    }

    private static func addBoxes(on root: SCNNode) {
        if root.childNode(withName: "htHiveBoxes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveBoxes"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.beeHiveExpandBox(index: i)
            b.position = SCNVector3(p.x + 2.5, 0.2 + Float(i) * 0.25, p.z - 1.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htHiveLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveLid"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.beeHiveExpandLid()
        l.position = SCNVector3(p.x + 2.5, 0.95, p.z - 1.5)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addFrames(on root: SCNNode) {
        if root.childNode(withName: "htHiveFrames", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveFrames"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let f = GeometryKit3D.beeHiveExpandFrame(index: i)
            f.position = SCNVector3(p.x + 2.35 + Float(i) * 0.08, 0.55, p.z - 1.5)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htHiveStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveStand"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.beeHiveExpandStand()
        s.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addVeil(on root: SCNNode) {
        if root.childNode(withName: "htHiveVeil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveVeil"
        let p = WorldCoords3D.place(.orchard)
        let v = GeometryKit3D.beeHiveExpandVeil()
        v.position = SCNVector3(p.x + 3.0, 0.05, p.z - 1.3)
        group.addChildNode(v); root.addChildNode(group)
    }

    private static func addSmoker(on root: SCNNode) {
        if root.childNode(withName: "htHiveSmoker", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveSmoker"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.beeHiveExpandSmoker()
        s.position = SCNVector3(p.x + 2.9, 0, p.z - 1.7)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addHoney(on root: SCNNode) {
        if root.childNode(withName: "htHiveHoney", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveHoney"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let h = GeometryKit3D.beeHiveExpandHoney(index: i)
            h.position = SCNVector3(p.x + 2.1 + Float(i) * 0.2, 0.08, p.z - 1.2)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addBees(on root: SCNNode) {
        if root.childNode(withName: "htHiveBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let b = GeometryKit3D.beeHiveExpandBee(index: i)
            b.position = SCNVector3(p.x + 2.3 + Float(i) * 0.12, 0.7 + Float(i % 2) * 0.1, p.z - 1.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htHiveFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveFlowers"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let f = GeometryKit3D.beeHiveExpandFlower(index: i)
            f.position = SCNVector3(p.x + 2.0 + Float(i) * 0.25, 0, p.z - 1.9)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHivePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHivePath"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.beeHiveExpandPath(index: i)
            s.position = SCNVector3(p.x + 2.2 + Float(i) * 0.4, 0, p.z - 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHiveBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.beeHiveExpandBase()
        b.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHiveShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiveShadow"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.beeHiveExpandShadow()
        s.position = SCNVector3(p.x + 2.5, 0.01, p.z - 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishBeeHiveExpandMaterials(on root: SCNNode) {
        let prefixes = ["htHive"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
