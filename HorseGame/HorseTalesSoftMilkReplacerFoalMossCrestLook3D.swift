import SceneKit
import UIKit

/// Soft HT SoftMilkReplacerFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkReplacerFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCRBlooms(on: root)
        addGCRStems(on: root)
        addGCRLeaves(on: root)
        addGCRBees(on: root)
        addGCRDew(on: root)
        addGCRGrass(on: root)
        addGCRButterfly(on: root)
        addGCRStone(on: root)
        addGCRSoil(on: root)
        addGCRCloth(on: root)
        addGCRBase(on: root)
        addGCRShadow(on: root)
        polishSoftMilkReplacerFoalMossCrestMaterials(on: root)
    }

    private static func addGCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkReplacerFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCRStems(on root: SCNNode) {
        if root.childNode(withName: "htGCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkReplacerFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkReplacerFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCRBees(on root: SCNNode) {
        if root.childNode(withName: "htGCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkReplacerFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCRDew(on root: SCNNode) {
        if root.childNode(withName: "htGCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkReplacerFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkReplacerFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkReplacerFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCRStone(on root: SCNNode) {
        if root.childNode(withName: "htGCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkReplacerFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMilkReplacerFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMilkReplacerFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCRBase(on root: SCNNode) {
        if root.childNode(withName: "htGCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMilkReplacerFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMilkReplacerFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkReplacerFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
