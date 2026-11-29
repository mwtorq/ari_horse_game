import SceneKit
import UIKit

/// Soft HT SoftNumberFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINBBlooms(on: root)
        addINBStems(on: root)
        addINBLeaves(on: root)
        addINBBees(on: root)
        addINBDew(on: root)
        addINBGrass(on: root)
        addINBButterfly(on: root)
        addINBStone(on: root)
        addINBSoil(on: root)
        addINBCloth(on: root)
        addINBBase(on: root)
        addINBShadow(on: root)
        polishSoftNumberFoldBarnMossCrestMaterials(on: root)
    }

    private static func addINBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINBStems(on root: SCNNode) {
        if root.childNode(withName: "htINBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINBBees(on root: SCNNode) {
        if root.childNode(withName: "htINBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINBDew(on root: SCNNode) {
        if root.childNode(withName: "htINBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINBGrass(on root: SCNNode) {
        if root.childNode(withName: "htINBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINBStone(on root: SCNNode) {
        if root.childNode(withName: "htINBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINBSoil(on root: SCNNode) {
        if root.childNode(withName: "htINBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINBCloth(on root: SCNNode) {
        if root.childNode(withName: "htINBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINBBase(on root: SCNNode) {
        if root.childNode(withName: "htINBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINBShadow(on root: SCNNode) {
        if root.childNode(withName: "htINBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
