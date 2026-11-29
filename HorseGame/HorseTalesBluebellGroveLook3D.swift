import SceneKit
import UIKit

/// Soft HT BluebellGrove accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBluebellGroveLook3D {

    static func applyAll(on root: SCNNode) {
        addBlueBlooms(on: root)
        addBlueStems(on: root)
        addBlueLeaves(on: root)
        addBlueBees(on: root)
        addBlueDew(on: root)
        addBlueMoss(on: root)
        addBlueFern(on: root)
        addBlueStone(on: root)
        addBlueSoil(on: root)
        addBlueCloth(on: root)
        addBlueBase(on: root)
        addBlueShadow(on: root)
        polishBluebellGroveMaterials(on: root)
    }

    private static func addBlueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.bluebellGroveBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.1, 0.18, p.z - 0.9 + Float(i / 4) * 0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlueStems(on root: SCNNode) {
        if root.childNode(withName: "htBlueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.bluebellGroveStem(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.1, 0.08, p.z - 0.9 + Float(i / 4) * 0.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBlueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.bluebellGroveLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.1, 0.06, p.z - 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlueBees(on root: SCNNode) {
        if root.childNode(withName: "htBlueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.bluebellGroveBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.3, p.z - 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlueDew(on root: SCNNode) {
        if root.childNode(withName: "htBlueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.bluebellGroveDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.16, p.z - 0.88)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlueMoss(on root: SCNNode) {
        if root.childNode(withName: "htBlueMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let m = GeometryKit3D.bluebellGroveMoss(index: i)
            m.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.04, p.z - 0.8)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }
    private static func addBlueFern(on root: SCNNode) {
        if root.childNode(withName: "htBlueFern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueFern"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.bluebellGroveFern(index: i)
            f.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.15, p.z - 1.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }
    private static func addBlueStone(on root: SCNNode) {
        if root.childNode(withName: "htBlueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.bluebellGroveStone(index: i)
            s.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z - 0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBlueSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.bluebellGroveSoil()
        s.position = SCNVector3(p.x + 0.6, 0.03, p.z - 0.9)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBlueCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.bluebellGroveCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z - 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBlueBase(on root: SCNNode) {
        if root.childNode(withName: "htBlueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.bluebellGroveBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z - 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBlueShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlueShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.bluebellGroveShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z - 0.9)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBluebellGroveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
