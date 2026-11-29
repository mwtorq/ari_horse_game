import SceneKit
import UIKit

/// Soft HT SoftSideriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPqiBlooms(on: root)
        addPqiStems(on: root)
        addPqiLeaves(on: root)
        addPqiBees(on: root)
        addPqiDew(on: root)
        addPqiGrass(on: root)
        addPqiButterfly(on: root)
        addPqiStone(on: root)
        addPqiSoil(on: root)
        addPqiCloth(on: root)
        addPqiBase(on: root)
        addPqiShadow(on: root)
        polishSoftSideriteMossCrestMaterials(on: root)
    }

    private static func addPqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqiStems(on root: SCNNode) {
        if root.childNode(withName: "htPqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqiBees(on root: SCNNode) {
        if root.childNode(withName: "htPqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqiDew(on root: SCNNode) {
        if root.childNode(withName: "htPqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqiStone(on root: SCNNode) {
        if root.childNode(withName: "htPqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSideriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSideriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqiBase(on root: SCNNode) {
        if root.childNode(withName: "htPqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSideriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSideriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
