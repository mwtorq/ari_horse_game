import SceneKit
import UIKit

/// Soft HT SoftApricotRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApricotRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKBBlooms(on: root)
        addAKBStems(on: root)
        addAKBLeaves(on: root)
        addAKBBees(on: root)
        addAKBDew(on: root)
        addAKBGrass(on: root)
        addAKBButterfly(on: root)
        addAKBStone(on: root)
        addAKBSoil(on: root)
        addAKBCloth(on: root)
        addAKBBase(on: root)
        addAKBShadow(on: root)
        polishSoftApricotRowMossCrestMaterials(on: root)
    }

    private static func addAKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softApricotRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKBStems(on root: SCNNode) {
        if root.childNode(withName: "htAKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softApricotRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softApricotRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKBBees(on root: SCNNode) {
        if root.childNode(withName: "htAKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softApricotRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKBDew(on root: SCNNode) {
        if root.childNode(withName: "htAKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softApricotRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softApricotRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softApricotRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKBStone(on root: SCNNode) {
        if root.childNode(withName: "htAKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softApricotRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softApricotRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softApricotRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKBBase(on root: SCNNode) {
        if root.childNode(withName: "htAKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softApricotRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softApricotRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApricotRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
