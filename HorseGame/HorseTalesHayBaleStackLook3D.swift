import SceneKit
import UIKit

/// Soft HT HayBaleStack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHayBaleStackLook3D {

    static func applyAll(on root: SCNNode) {
        addHayBales(on: root)
        addHayTwine(on: root)
        addHayFork(on: root)
        addHayLoose(on: root)
        addHayLadder(on: root)
        addHayTarp(on: root)
        addHayMouse(on: root)
        addHayCart(on: root)
        addHaySign(on: root)
        addHayPost(on: root)
        addHayBase(on: root)
        addHayShadow(on: root)
        polishHayBaleStackMaterials(on: root)
    }

    private static func addHayBales(on root: SCNNode) {
        if root.childNode(withName: "htHayBales", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayBales"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<6 {
            let b = GeometryKit3D.hayBaleStackBale(index: i)
            let row = i / 3; let col = i % 3
            b.position = SCNVector3(p.x + 1.5 + Float(col) * 0.75 - 0.75, 0.2 + Float(row) * 0.42, p.z - 1.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addHayTwine(on root: SCNNode) {
        if root.childNode(withName: "htHayTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayTwine"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let t = GeometryKit3D.hayBaleStackTwine(index: i)
            t.position = SCNVector3(p.x + 1.5 + Float(i % 2) * 0.75 - 0.35, 0.25 + Float(i / 2) * 0.42, p.z - 1.5)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addHayFork(on root: SCNNode) {
        if root.childNode(withName: "htHayFork", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayFork"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.hayBaleStackPitchfork()
        f.position = SCNVector3(p.x + 2.5, 0.5, p.z - 1.3)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addHayLoose(on root: SCNNode) {
        if root.childNode(withName: "htHayLoose", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayLoose"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.hayBaleStackLoose()
        h.position = SCNVector3(p.x + 1.0, 0.08, p.z - 1.3)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addHayLadder(on root: SCNNode) {
        if root.childNode(withName: "htHayLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayLadder"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.hayBaleStackLadder()
        l.position = SCNVector3(p.x + 2.6, 0.6, p.z - 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addHayTarp(on root: SCNNode) {
        if root.childNode(withName: "htHayTarp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayTarp"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.hayBaleStackTarpaulin()
        t.position = SCNVector3(p.x + 1.5, 0.85, p.z - 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addHayMouse(on root: SCNNode) {
        if root.childNode(withName: "htHayMouse", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayMouse"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.hayBaleStackMouse()
        m.position = SCNVector3(p.x + 1.2, 0.12, p.z - 1.7)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addHayCart(on root: SCNNode) {
        if root.childNode(withName: "htHayCart", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayCart"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.hayBaleStackCart()
        c.position = SCNVector3(p.x + 0.7, 0.15, p.z - 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addHaySign(on root: SCNNode) {
        if root.childNode(withName: "htHaySign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaySign"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.hayBaleStackSign()
        s.position = SCNVector3(p.x + 1.5, 1.1, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHayPost(on root: SCNNode) {
        if root.childNode(withName: "htHayPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayPost"
        let p = WorldCoords3D.place(.barn)
        let p2 = GeometryKit3D.hayBaleStackPost()
        p2.position = SCNVector3(p.x + 1.5, 0.5, p.z - 1.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addHayBase(on root: SCNNode) {
        if root.childNode(withName: "htHayBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.hayBaleStackBase()
        b.position = SCNVector3(p.x + 1.5, 0.01, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHayShadow(on root: SCNNode) {
        if root.childNode(withName: "htHayShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHayShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.hayBaleStackShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z - 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishHayBaleStackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
