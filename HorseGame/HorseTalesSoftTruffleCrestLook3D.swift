import SceneKit
import UIKit

/// Soft HT SoftTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrvBlooms(on: root)
        addTrvStems(on: root)
        addTrvLeaves(on: root)
        addTrvBees(on: root)
        addTrvDew(on: root)
        addTrvGrass(on: root)
        addTrvButterfly(on: root)
        addTrvStone(on: root)
        addTrvSoil(on: root)
        addTrvCloth(on: root)
        addTrvBase(on: root)
        addTrvShadow(on: root)
        polishSoftTruffleCrestMaterials(on: root)
    }

    private static func addTrvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrvStems(on root: SCNNode) {
        if root.childNode(withName: "htTrvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrvBees(on root: SCNNode) {
        if root.childNode(withName: "htTrvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrvDew(on root: SCNNode) {
        if root.childNode(withName: "htTrvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrvGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrvStone(on root: SCNNode) {
        if root.childNode(withName: "htTrvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrvSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrvCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrvBase(on root: SCNNode) {
        if root.childNode(withName: "htTrvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrvShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrvShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
