import SceneKit
import UIKit

/// Soft HT SoftLampShadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLampShadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCaiBlooms(on: root)
        addCaiStems(on: root)
        addCaiLeaves(on: root)
        addCaiBees(on: root)
        addCaiDew(on: root)
        addCaiGrass(on: root)
        addCaiButterfly(on: root)
        addCaiStone(on: root)
        addCaiSoil(on: root)
        addCaiCloth(on: root)
        addCaiBase(on: root)
        addCaiShadow(on: root)
        polishSoftLampShadeMossCrestMaterials(on: root)
    }

    private static func addCaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLampShadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaiStems(on root: SCNNode) {
        if root.childNode(withName: "htCaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLampShadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLampShadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCaiBees(on root: SCNNode) {
        if root.childNode(withName: "htCaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLampShadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaiDew(on root: SCNNode) {
        if root.childNode(withName: "htCaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLampShadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLampShadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLampShadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaiStone(on root: SCNNode) {
        if root.childNode(withName: "htCaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLampShadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLampShadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLampShadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaiBase(on root: SCNNode) {
        if root.childNode(withName: "htCaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLampShadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLampShadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLampShadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
