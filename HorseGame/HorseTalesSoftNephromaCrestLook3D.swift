import SceneKit
import UIKit

/// Soft HT SoftNephromaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNephromaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOaiBlooms(on: root)
        addOaiStems(on: root)
        addOaiLeaves(on: root)
        addOaiBees(on: root)
        addOaiDew(on: root)
        addOaiGrass(on: root)
        addOaiButterfly(on: root)
        addOaiStone(on: root)
        addOaiSoil(on: root)
        addOaiCloth(on: root)
        addOaiBase(on: root)
        addOaiShadow(on: root)
        polishSoftNephromaCrestMaterials(on: root)
    }

    private static func addOaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNephromaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaiStems(on root: SCNNode) {
        if root.childNode(withName: "htOaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNephromaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNephromaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOaiBees(on root: SCNNode) {
        if root.childNode(withName: "htOaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNephromaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaiDew(on root: SCNNode) {
        if root.childNode(withName: "htOaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNephromaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNephromaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNephromaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaiStone(on root: SCNNode) {
        if root.childNode(withName: "htOaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNephromaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNephromaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNephromaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaiBase(on root: SCNNode) {
        if root.childNode(withName: "htOaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNephromaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNephromaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNephromaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
