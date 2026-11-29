import SceneKit
import UIKit

/// Soft HT LadybugLog accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLadybugLogLook3D {

    static func applyAll(on root: SCNNode) {
        addLadyLog(on: root)
        addLadyBugs(on: root)
        addLadyMoss(on: root)
        addLadyShrooms(on: root)
        addLadyFerns(on: root)
        addLadyLeaves(on: root)
        addLadyDew(on: root)
        addLadyStones(on: root)
        addLadyAnts(on: root)
        addLadyCloth(on: root)
        addLadyBase(on: root)
        addLadyShadow(on: root)
        polishLadybugLogMaterials(on: root)
    }

    private static func addLadyLog(on root: SCNNode) {
        if root.childNode(withName: "htLadyLog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyLog"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.ladybugLogBody()
        l.position = SCNVector3(p.x - 0.9, 0.12, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addLadyBugs(on root: SCNNode) {
        if root.childNode(withName: "htLadyBugs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyBugs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let b = GeometryKit3D.ladybugLogBug(index: i)
            b.position = SCNVector3(p.x - 1.1 + Float(i) * 0.1, 0.2, p.z - 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLadyMoss(on root: SCNNode) {
        if root.childNode(withName: "htLadyMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let m = GeometryKit3D.ladybugLogMoss(index: i)
            m.position = SCNVector3(p.x - 1.15 + Float(i) * 0.15, 0.2, p.z - 0.55)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addLadyShrooms(on root: SCNNode) {
        if root.childNode(withName: "htLadyShrooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyShrooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.ladybugLogMushroom(index: i)
            s.position = SCNVector3(p.x - 1.05 + Float(i) * 0.15, 0.18, p.z - 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLadyFerns(on root: SCNNode) {
        if root.childNode(withName: "htLadyFerns", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyFerns"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.ladybugLogFern(index: i)
            f.position = SCNVector3(p.x - 0.75 + Float(i) * 0.12, 0.25, p.z - 0.55)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addLadyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLadyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let l = GeometryKit3D.ladybugLogLeaf(index: i)
            l.position = SCNVector3(p.x - 1.1 + Float(i) * 0.15, 0.08, p.z - 0.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addLadyDew(on root: SCNNode) {
        if root.childNode(withName: "htLadyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let d = GeometryKit3D.ladybugLogDew(index: i)
            d.position = SCNVector3(p.x - 1.0 + Float(i) * 0.08, 0.25, p.z - 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addLadyStones(on root: SCNNode) {
        if root.childNode(withName: "htLadyStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.ladybugLogStone(index: i)
            s.position = SCNVector3(p.x - 1.15 + Float(i) * 0.2, 0.06, p.z - 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLadyAnts(on root: SCNNode) {
        if root.childNode(withName: "htLadyAnts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyAnts"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let a = GeometryKit3D.ladybugLogAnt(index: i)
            a.position = SCNVector3(p.x - 1.05 + Float(i) * 0.06, 0.15, p.z - 0.5)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addLadyCloth(on root: SCNNode) {
        if root.childNode(withName: "htLadyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.ladybugLogCloth()
        c.position = SCNVector3(p.x - 0.9, 0.04, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLadyBase(on root: SCNNode) {
        if root.childNode(withName: "htLadyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.ladybugLogBase()
        b.position = SCNVector3(p.x - 0.9, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLadyShadow(on root: SCNNode) {
        if root.childNode(withName: "htLadyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadyShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.ladybugLogShadow()
        sh.position = SCNVector3(p.x - 0.9, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishLadybugLogMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
