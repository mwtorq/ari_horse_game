import SceneKit
import UIKit

/// Soft HT SoftJetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXyiBlooms(on: root)
        addXyiStems(on: root)
        addXyiLeaves(on: root)
        addXyiBees(on: root)
        addXyiDew(on: root)
        addXyiGrass(on: root)
        addXyiButterfly(on: root)
        addXyiStone(on: root)
        addXyiSoil(on: root)
        addXyiCloth(on: root)
        addXyiBase(on: root)
        addXyiShadow(on: root)
        polishSoftJetMossCrestMaterials(on: root)
    }

    private static func addXyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyiStems(on root: SCNNode) {
        if root.childNode(withName: "htXyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXyiBees(on root: SCNNode) {
        if root.childNode(withName: "htXyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyiDew(on root: SCNNode) {
        if root.childNode(withName: "htXyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyiStone(on root: SCNNode) {
        if root.childNode(withName: "htXyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyiBase(on root: SCNNode) {
        if root.childNode(withName: "htXyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
