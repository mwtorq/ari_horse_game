import SceneKit
import UIKit

/// Soft HT SoftSlimeMoldCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlimeMoldCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKpwBlooms(on: root)
        addKpwStems(on: root)
        addKpwLeaves(on: root)
        addKpwBees(on: root)
        addKpwDew(on: root)
        addKpwGrass(on: root)
        addKpwButterfly(on: root)
        addKpwStone(on: root)
        addKpwSoil(on: root)
        addKpwCloth(on: root)
        addKpwBase(on: root)
        addKpwShadow(on: root)
        polishSoftSlimeMoldCrestMaterials(on: root)
    }

    private static func addKpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlimeMoldCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpwStems(on root: SCNNode) {
        if root.childNode(withName: "htKpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlimeMoldCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlimeMoldCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKpwBees(on root: SCNNode) {
        if root.childNode(withName: "htKpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlimeMoldCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpwDew(on root: SCNNode) {
        if root.childNode(withName: "htKpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlimeMoldCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlimeMoldCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlimeMoldCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpwStone(on root: SCNNode) {
        if root.childNode(withName: "htKpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlimeMoldCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlimeMoldCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlimeMoldCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpwBase(on root: SCNNode) {
        if root.childNode(withName: "htKpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlimeMoldCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlimeMoldCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlimeMoldCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
