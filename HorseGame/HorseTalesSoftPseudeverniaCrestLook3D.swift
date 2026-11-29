import SceneKit
import UIKit

/// Soft HT SoftPseudeverniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPseudeverniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLaiBlooms(on: root)
        addLaiStems(on: root)
        addLaiLeaves(on: root)
        addLaiBees(on: root)
        addLaiDew(on: root)
        addLaiGrass(on: root)
        addLaiButterfly(on: root)
        addLaiStone(on: root)
        addLaiSoil(on: root)
        addLaiCloth(on: root)
        addLaiBase(on: root)
        addLaiShadow(on: root)
        polishSoftPseudeverniaCrestMaterials(on: root)
    }

    private static func addLaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPseudeverniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaiStems(on root: SCNNode) {
        if root.childNode(withName: "htLaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPseudeverniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPseudeverniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLaiBees(on root: SCNNode) {
        if root.childNode(withName: "htLaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPseudeverniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaiDew(on root: SCNNode) {
        if root.childNode(withName: "htLaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPseudeverniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPseudeverniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPseudeverniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaiStone(on root: SCNNode) {
        if root.childNode(withName: "htLaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPseudeverniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPseudeverniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPseudeverniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaiBase(on root: SCNNode) {
        if root.childNode(withName: "htLaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPseudeverniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPseudeverniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPseudeverniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
