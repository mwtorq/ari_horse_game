import SceneKit
import UIKit

/// Soft HT SoftStereocaulonCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStereocaulonCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQaiBlooms(on: root)
        addQaiStems(on: root)
        addQaiLeaves(on: root)
        addQaiBees(on: root)
        addQaiDew(on: root)
        addQaiGrass(on: root)
        addQaiButterfly(on: root)
        addQaiStone(on: root)
        addQaiSoil(on: root)
        addQaiCloth(on: root)
        addQaiBase(on: root)
        addQaiShadow(on: root)
        polishSoftStereocaulonCrestMaterials(on: root)
    }

    private static func addQaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStereocaulonCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaiStems(on root: SCNNode) {
        if root.childNode(withName: "htQaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStereocaulonCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStereocaulonCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQaiBees(on root: SCNNode) {
        if root.childNode(withName: "htQaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStereocaulonCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaiDew(on root: SCNNode) {
        if root.childNode(withName: "htQaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStereocaulonCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStereocaulonCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStereocaulonCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaiStone(on root: SCNNode) {
        if root.childNode(withName: "htQaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStereocaulonCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStereocaulonCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStereocaulonCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaiBase(on root: SCNNode) {
        if root.childNode(withName: "htQaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStereocaulonCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStereocaulonCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStereocaulonCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
