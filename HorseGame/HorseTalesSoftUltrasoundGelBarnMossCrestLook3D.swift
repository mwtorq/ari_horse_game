import SceneKit
import UIKit

/// Soft HT SoftUltrasoundGelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUltrasoundGelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFBBlooms(on: root)
        addGFBStems(on: root)
        addGFBLeaves(on: root)
        addGFBBees(on: root)
        addGFBDew(on: root)
        addGFBGrass(on: root)
        addGFBButterfly(on: root)
        addGFBStone(on: root)
        addGFBSoil(on: root)
        addGFBCloth(on: root)
        addGFBBase(on: root)
        addGFBShadow(on: root)
        polishSoftUltrasoundGelBarnMossCrestMaterials(on: root)
    }

    private static func addGFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softUltrasoundGelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFBStems(on root: SCNNode) {
        if root.childNode(withName: "htGFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softUltrasoundGelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softUltrasoundGelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFBBees(on root: SCNNode) {
        if root.childNode(withName: "htGFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softUltrasoundGelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFBDew(on root: SCNNode) {
        if root.childNode(withName: "htGFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softUltrasoundGelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softUltrasoundGelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softUltrasoundGelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFBStone(on root: SCNNode) {
        if root.childNode(withName: "htGFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softUltrasoundGelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softUltrasoundGelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softUltrasoundGelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFBBase(on root: SCNNode) {
        if root.childNode(withName: "htGFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softUltrasoundGelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softUltrasoundGelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUltrasoundGelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
