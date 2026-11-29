import SceneKit
import UIKit

/// Soft HT BluestemTuft accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBluestemTuftLook3D {

    static func applyAll(on root: SCNNode) {
        addBstBlooms(on: root)
        addBstStems(on: root)
        addBstLeaves(on: root)
        addBstBees(on: root)
        addBstDew(on: root)
        addBstGrass(on: root)
        addBstButterfly(on: root)
        addBstStone(on: root)
        addBstSoil(on: root)
        addBstCloth(on: root)
        addBstBase(on: root)
        addBstShadow(on: root)
        polishBluestemTuftMaterials(on: root)
    }

    private static func addBstBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBstBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.bluestemTuftBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.22, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBstStems(on root: SCNNode) {
        if root.childNode(withName: "htBstStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.bluestemTuftStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.11, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBstLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBstLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.bluestemTuftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.25, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBstBees(on root: SCNNode) {
        if root.childNode(withName: "htBstBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.bluestemTuftBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.32, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBstDew(on root: SCNNode) {
        if root.childNode(withName: "htBstDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.bluestemTuftDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.12, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBstGrass(on root: SCNNode) {
        if root.childNode(withName: "htBstGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.bluestemTuftGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.24, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBstButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBstButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.bluestemTuftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.38, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBstStone(on root: SCNNode) {
        if root.childNode(withName: "htBstStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.bluestemTuftStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBstSoil(on root: SCNNode) {
        if root.childNode(withName: "htBstSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.bluestemTuftSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBstCloth(on root: SCNNode) {
        if root.childNode(withName: "htBstCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.bluestemTuftCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBstBase(on root: SCNNode) {
        if root.childNode(withName: "htBstBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.bluestemTuftBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBstShadow(on root: SCNNode) {
        if root.childNode(withName: "htBstShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBstShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.bluestemTuftShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBluestemTuftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
