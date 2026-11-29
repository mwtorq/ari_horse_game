import SceneKit
import UIKit

/// Soft HT SoftHopeChestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHopeChestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEaiBlooms(on: root)
        addEaiStems(on: root)
        addEaiLeaves(on: root)
        addEaiBees(on: root)
        addEaiDew(on: root)
        addEaiGrass(on: root)
        addEaiButterfly(on: root)
        addEaiStone(on: root)
        addEaiSoil(on: root)
        addEaiCloth(on: root)
        addEaiBase(on: root)
        addEaiShadow(on: root)
        polishSoftHopeChestMossCrestMaterials(on: root)
    }

    private static func addEaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHopeChestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaiStems(on root: SCNNode) {
        if root.childNode(withName: "htEaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHopeChestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHopeChestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEaiBees(on root: SCNNode) {
        if root.childNode(withName: "htEaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHopeChestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaiDew(on root: SCNNode) {
        if root.childNode(withName: "htEaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHopeChestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHopeChestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHopeChestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaiStone(on root: SCNNode) {
        if root.childNode(withName: "htEaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHopeChestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHopeChestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHopeChestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaiBase(on root: SCNNode) {
        if root.childNode(withName: "htEaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHopeChestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHopeChestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHopeChestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
