import SceneKit
import UIKit

/// Soft HT SoftGoethiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoethiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOqiBlooms(on: root)
        addOqiStems(on: root)
        addOqiLeaves(on: root)
        addOqiBees(on: root)
        addOqiDew(on: root)
        addOqiGrass(on: root)
        addOqiButterfly(on: root)
        addOqiStone(on: root)
        addOqiSoil(on: root)
        addOqiCloth(on: root)
        addOqiBase(on: root)
        addOqiShadow(on: root)
        polishSoftGoethiteMossCrestMaterials(on: root)
    }

    private static func addOqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoethiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqiStems(on root: SCNNode) {
        if root.childNode(withName: "htOqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoethiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoethiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOqiBees(on root: SCNNode) {
        if root.childNode(withName: "htOqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoethiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqiDew(on root: SCNNode) {
        if root.childNode(withName: "htOqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoethiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoethiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoethiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqiStone(on root: SCNNode) {
        if root.childNode(withName: "htOqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoethiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoethiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoethiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqiBase(on root: SCNNode) {
        if root.childNode(withName: "htOqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoethiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoethiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoethiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
