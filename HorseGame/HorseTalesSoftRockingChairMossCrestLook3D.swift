import SceneKit
import UIKit

/// Soft HT SoftRockingChairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockingChairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWaiBlooms(on: root)
        addWaiStems(on: root)
        addWaiLeaves(on: root)
        addWaiBees(on: root)
        addWaiDew(on: root)
        addWaiGrass(on: root)
        addWaiButterfly(on: root)
        addWaiStone(on: root)
        addWaiSoil(on: root)
        addWaiCloth(on: root)
        addWaiBase(on: root)
        addWaiShadow(on: root)
        polishSoftRockingChairMossCrestMaterials(on: root)
    }

    private static func addWaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockingChairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaiStems(on root: SCNNode) {
        if root.childNode(withName: "htWaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockingChairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockingChairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWaiBees(on root: SCNNode) {
        if root.childNode(withName: "htWaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockingChairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaiDew(on root: SCNNode) {
        if root.childNode(withName: "htWaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockingChairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockingChairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockingChairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaiStone(on root: SCNNode) {
        if root.childNode(withName: "htWaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockingChairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockingChairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockingChairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaiBase(on root: SCNNode) {
        if root.childNode(withName: "htWaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockingChairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockingChairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockingChairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
