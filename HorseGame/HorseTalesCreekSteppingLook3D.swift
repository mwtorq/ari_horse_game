import SceneKit
import UIKit

/// Soft HT creek stepping accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCreekSteppingLook3D {

    static func applyAll(on root: SCNNode) {
        addStones(on: root)
        addRipples(on: root)
        addMoss(on: root)
        addFerns(on: root)
        addBank(on: root)
        addLog(on: root)
        addFish(on: root)
        addReeds(on: root)
        addPath(on: root)
        addBase(on: root)
        addFroth(on: root)
        addShadow(on: root)
        polishCreekSteppingMaterials(on: root)
    }

    private static func addStones(on root: SCNNode) {
        if root.childNode(withName: "htCreekStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let s = GeometryKit3D.creekSteppingStone(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.55, 0.05, p.z - 1.0 + Float(i % 2) * 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addRipples(on root: SCNNode) {
        if root.childNode(withName: "htCreekRipples", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekRipples"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let r = GeometryKit3D.creekSteppingRipple(index: i)
            r.position = SCNVector3(p.x + 0.8 + Float(i) * 0.6, 0.02, p.z - 1.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htCreekMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.creekSteppingMoss(index: i)
            m.position = SCNVector3(p.x + 0.4 + Float(i) * 0.5, 0.12, p.z - 0.8)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addFerns(on root: SCNNode) {
        if root.childNode(withName: "htCreekFerns", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekFerns"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let f = GeometryKit3D.creekSteppingFern(index: i)
            f.position = SCNVector3(p.x + 0.2 + Float(i) * 0.4, 0, p.z - 1.6)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBank(on root: SCNNode) {
        if root.childNode(withName: "htCreekBank", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekBank"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.creekSteppingBank()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 1.8)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLog(on root: SCNNode) {
        if root.childNode(withName: "htCreekLog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekLog"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.creekSteppingLog()
        l.position = SCNVector3(p.x + 3.0, 0.1, p.z - 1.2)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addFish(on root: SCNNode) {
        if root.childNode(withName: "htCreekFish", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekFish"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let f = GeometryKit3D.creekSteppingFish(index: i)
            f.position = SCNVector3(p.x + 1.0 + Float(i) * 0.8, 0.05, p.z - 0.9)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addReeds(on root: SCNNode) {
        if root.childNode(withName: "htCreekReeds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekReeds"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let r = GeometryKit3D.creekSteppingReed(index: i)
            r.position = SCNVector3(p.x + 0.3 + Float(i) * 0.35, 0, p.z - 0.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htCreekPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekPath"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.creekSteppingPath(index: i)
            s.position = SCNVector3(p.x + 0.2 + Float(i) * 0.45, 0, p.z - 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htCreekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.creekSteppingBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addFroth(on root: SCNNode) {
        if root.childNode(withName: "htCreekFroth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekFroth"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.creekSteppingFroth()
        f.position = SCNVector3(p.x + 2.0, 0.03, p.z - 1.1)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htCreekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreekShadow"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.creekSteppingShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z - 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishCreekSteppingMaterials(on root: SCNNode) {
        let prefixes = ["htCreek"]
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
