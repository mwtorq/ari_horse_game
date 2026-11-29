import SceneKit
import UIKit

/// Soft HT SoftAxleGreaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAxleGreaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTBBlooms(on: root)
        addCTBStems(on: root)
        addCTBLeaves(on: root)
        addCTBBees(on: root)
        addCTBDew(on: root)
        addCTBGrass(on: root)
        addCTBButterfly(on: root)
        addCTBStone(on: root)
        addCTBSoil(on: root)
        addCTBCloth(on: root)
        addCTBBase(on: root)
        addCTBShadow(on: root)
        polishSoftAxleGreaseMossCrestMaterials(on: root)
    }

    private static func addCTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAxleGreaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTBStems(on root: SCNNode) {
        if root.childNode(withName: "htCTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAxleGreaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAxleGreaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTBBees(on root: SCNNode) {
        if root.childNode(withName: "htCTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAxleGreaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTBDew(on root: SCNNode) {
        if root.childNode(withName: "htCTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAxleGreaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAxleGreaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAxleGreaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTBStone(on root: SCNNode) {
        if root.childNode(withName: "htCTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAxleGreaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxleGreaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxleGreaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTBBase(on root: SCNNode) {
        if root.childNode(withName: "htCTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxleGreaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxleGreaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAxleGreaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
