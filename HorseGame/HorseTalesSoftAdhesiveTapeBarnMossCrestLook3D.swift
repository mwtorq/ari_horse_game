import SceneKit
import UIKit

/// Soft HT SoftAdhesiveTapeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdhesiveTapeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDMBlooms(on: root)
        addGDMStems(on: root)
        addGDMLeaves(on: root)
        addGDMBees(on: root)
        addGDMDew(on: root)
        addGDMGrass(on: root)
        addGDMButterfly(on: root)
        addGDMStone(on: root)
        addGDMSoil(on: root)
        addGDMCloth(on: root)
        addGDMBase(on: root)
        addGDMShadow(on: root)
        polishSoftAdhesiveTapeBarnMossCrestMaterials(on: root)
    }

    private static func addGDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdhesiveTapeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDMStems(on root: SCNNode) {
        if root.childNode(withName: "htGDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdhesiveTapeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdhesiveTapeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDMBees(on root: SCNNode) {
        if root.childNode(withName: "htGDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdhesiveTapeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDMDew(on root: SCNNode) {
        if root.childNode(withName: "htGDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdhesiveTapeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdhesiveTapeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdhesiveTapeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDMStone(on root: SCNNode) {
        if root.childNode(withName: "htGDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdhesiveTapeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAdhesiveTapeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAdhesiveTapeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDMBase(on root: SCNNode) {
        if root.childNode(withName: "htGDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAdhesiveTapeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAdhesiveTapeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdhesiveTapeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
