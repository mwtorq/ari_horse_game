import SceneKit
import UIKit

/// Soft HT chicken coop expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesChickenCoopExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addRoof(on: root)
        addNest(on: root)
        addRamp(on: root)
        addWire(on: root)
        addFeed(on: root)
        addWaterer(on: root)
        addHens(on: root)
        addEggs(on: root)
        addPerch(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishChickenCoopExpandMaterials(on: root)
    }

    private static func addRoof(on root: SCNNode) {
        if root.childNode(withName: "htCoopRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopRoof"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.chickenCoopExpandRoof()
        r.position = SCNVector3(p.x + 3.0, 1.2, p.z - 2.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addNest(on root: SCNNode) {
        if root.childNode(withName: "htCoopNest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopNest"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let n = GeometryKit3D.chickenCoopExpandNest(index: i)
            n.position = SCNVector3(p.x + 2.7 + Float(i) * 0.3, 0.4, p.z - 2.5)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addRamp(on root: SCNNode) {
        if root.childNode(withName: "htCoopRamp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopRamp"
        let p = WorldCoords3D.place(.barn)
        let ramp = GeometryKit3D.chickenCoopExpandRamp()
        ramp.position = SCNVector3(p.x + 3.0, 0.2, p.z - 2.0)
        ramp.eulerAngles.x = -0.4
        group.addChildNode(ramp); root.addChildNode(group)
    }

    private static func addWire(on root: SCNNode) {
        if root.childNode(withName: "htCoopWire", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopWire"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let w = GeometryKit3D.chickenCoopExpandWire(index: i)
            w.position = SCNVector3(p.x + 2.5 + Float(i) * 0.5, 0.4, p.z - 1.8)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addFeed(on root: SCNNode) {
        if root.childNode(withName: "htCoopFeed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopFeed"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.chickenCoopExpandFeed()
        f.position = SCNVector3(p.x + 2.4, 0, p.z - 2.2)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addWaterer(on root: SCNNode) {
        if root.childNode(withName: "htCoopWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopWater"
        let p = WorldCoords3D.place(.barn)
        let w = GeometryKit3D.chickenCoopExpandWaterer()
        w.position = SCNVector3(p.x + 3.5, 0, p.z - 2.2)
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addHens(on root: SCNNode) {
        if root.childNode(withName: "htCoopHens", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopHens"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.chickenCoopExpandHen(index: i)
            h.position = SCNVector3(p.x + 2.6 + Float(i) * 0.35, 0.08, p.z - 1.9)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addEggs(on root: SCNNode) {
        if root.childNode(withName: "htCoopEggs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopEggs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let e = GeometryKit3D.chickenCoopExpandEgg(index: i)
            e.position = SCNVector3(p.x + 2.75 + Float(i % 2) * 0.12, 0.48, p.z - 2.45 + Float(i / 2) * 0.1)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addPerch(on root: SCNNode) {
        if root.childNode(withName: "htCoopPerch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopPerch"
        let p = WorldCoords3D.place(.barn)
        let perch = GeometryKit3D.chickenCoopExpandPerch()
        perch.position = SCNVector3(p.x + 3.0, 0.7, p.z - 2.5)
        group.addChildNode(perch); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htCoopPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.chickenCoopExpandPath(index: i)
            s.position = SCNVector3(p.x + 2.5 + Float(i) * 0.4, 0, p.z - 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htCoopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.chickenCoopExpandBase()
        b.position = SCNVector3(p.x + 3.0, 0, p.z - 2.3)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htCoopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoopShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.chickenCoopExpandShadow()
        s.position = SCNVector3(p.x + 3.0, 0.01, p.z - 2.3)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishChickenCoopExpandMaterials(on root: SCNNode) {
        let prefixes = ["htCoop"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
