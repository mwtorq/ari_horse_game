import SceneKit
import UIKit

/// Soft HT SoftBryoriaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBryoriaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJaiBlooms(on: root)
        addJaiStems(on: root)
        addJaiLeaves(on: root)
        addJaiBees(on: root)
        addJaiDew(on: root)
        addJaiGrass(on: root)
        addJaiButterfly(on: root)
        addJaiStone(on: root)
        addJaiSoil(on: root)
        addJaiCloth(on: root)
        addJaiBase(on: root)
        addJaiShadow(on: root)
        polishSoftBryoriaCrestMaterials(on: root)
    }

    private static func addJaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBryoriaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaiStems(on root: SCNNode) {
        if root.childNode(withName: "htJaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBryoriaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBryoriaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJaiBees(on root: SCNNode) {
        if root.childNode(withName: "htJaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBryoriaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaiDew(on root: SCNNode) {
        if root.childNode(withName: "htJaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBryoriaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBryoriaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBryoriaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaiStone(on root: SCNNode) {
        if root.childNode(withName: "htJaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBryoriaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBryoriaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBryoriaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaiBase(on root: SCNNode) {
        if root.childNode(withName: "htJaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBryoriaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBryoriaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBryoriaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
