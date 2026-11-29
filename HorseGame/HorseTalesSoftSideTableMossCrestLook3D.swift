import SceneKit
import UIKit

/// Soft HT SoftSideTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBaiBlooms(on: root)
        addBaiStems(on: root)
        addBaiLeaves(on: root)
        addBaiBees(on: root)
        addBaiDew(on: root)
        addBaiGrass(on: root)
        addBaiButterfly(on: root)
        addBaiStone(on: root)
        addBaiSoil(on: root)
        addBaiCloth(on: root)
        addBaiBase(on: root)
        addBaiShadow(on: root)
        polishSoftSideTableMossCrestMaterials(on: root)
    }

    private static func addBaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaiStems(on root: SCNNode) {
        if root.childNode(withName: "htBaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBaiBees(on root: SCNNode) {
        if root.childNode(withName: "htBaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaiDew(on root: SCNNode) {
        if root.childNode(withName: "htBaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaiStone(on root: SCNNode) {
        if root.childNode(withName: "htBaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaiBase(on root: SCNNode) {
        if root.childNode(withName: "htBaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
