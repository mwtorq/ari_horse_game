import SceneKit
import UIKit

/// Soft HT SoftCalendulaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addClmBlooms(on: root)
        addClmStems(on: root)
        addClmLeaves(on: root)
        addClmBees(on: root)
        addClmDew(on: root)
        addClmGrass(on: root)
        addClmButterfly(on: root)
        addClmStone(on: root)
        addClmSoil(on: root)
        addClmCloth(on: root)
        addClmBase(on: root)
        addClmShadow(on: root)
        polishSoftCalendulaBloomMaterials(on: root)
    }

    private static func addClmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClmStems(on root: SCNNode) {
        if root.childNode(withName: "htClmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClmBees(on root: SCNNode) {
        if root.childNode(withName: "htClmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClmDew(on root: SCNNode) {
        if root.childNode(withName: "htClmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClmGrass(on root: SCNNode) {
        if root.childNode(withName: "htClmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClmStone(on root: SCNNode) {
        if root.childNode(withName: "htClmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClmSoil(on root: SCNNode) {
        if root.childNode(withName: "htClmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClmCloth(on root: SCNNode) {
        if root.childNode(withName: "htClmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClmBase(on root: SCNNode) {
        if root.childNode(withName: "htClmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClmShadow(on root: SCNNode) {
        if root.childNode(withName: "htClmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
