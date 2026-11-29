import SceneKit
import UIKit

/// Soft HT SoftOttomanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOttomanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAaiBlooms(on: root)
        addAaiStems(on: root)
        addAaiLeaves(on: root)
        addAaiBees(on: root)
        addAaiDew(on: root)
        addAaiGrass(on: root)
        addAaiButterfly(on: root)
        addAaiStone(on: root)
        addAaiSoil(on: root)
        addAaiCloth(on: root)
        addAaiBase(on: root)
        addAaiShadow(on: root)
        polishSoftOttomanMossCrestMaterials(on: root)
    }

    private static func addAaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOttomanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaiStems(on root: SCNNode) {
        if root.childNode(withName: "htAaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOttomanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOttomanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAaiBees(on root: SCNNode) {
        if root.childNode(withName: "htAaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOttomanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaiDew(on root: SCNNode) {
        if root.childNode(withName: "htAaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOttomanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOttomanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOttomanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaiStone(on root: SCNNode) {
        if root.childNode(withName: "htAaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOttomanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOttomanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOttomanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaiBase(on root: SCNNode) {
        if root.childNode(withName: "htAaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOttomanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOttomanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOttomanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
