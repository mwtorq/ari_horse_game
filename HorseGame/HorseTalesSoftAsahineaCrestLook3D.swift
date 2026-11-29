import SceneKit
import UIKit

/// Soft HT SoftAsahineaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsahineaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVaiBlooms(on: root)
        addVaiStems(on: root)
        addVaiLeaves(on: root)
        addVaiBees(on: root)
        addVaiDew(on: root)
        addVaiGrass(on: root)
        addVaiButterfly(on: root)
        addVaiStone(on: root)
        addVaiSoil(on: root)
        addVaiCloth(on: root)
        addVaiBase(on: root)
        addVaiShadow(on: root)
        polishSoftAsahineaCrestMaterials(on: root)
    }

    private static func addVaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsahineaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaiStems(on root: SCNNode) {
        if root.childNode(withName: "htVaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsahineaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsahineaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVaiBees(on root: SCNNode) {
        if root.childNode(withName: "htVaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsahineaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaiDew(on root: SCNNode) {
        if root.childNode(withName: "htVaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsahineaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsahineaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsahineaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaiStone(on root: SCNNode) {
        if root.childNode(withName: "htVaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsahineaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsahineaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsahineaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaiBase(on root: SCNNode) {
        if root.childNode(withName: "htVaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsahineaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsahineaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsahineaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
