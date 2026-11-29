import SceneKit
import UIKit

/// Soft HT SoftRoundPenSaltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenSaltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCMBlooms(on: root)
        addHCMStems(on: root)
        addHCMLeaves(on: root)
        addHCMBees(on: root)
        addHCMDew(on: root)
        addHCMGrass(on: root)
        addHCMButterfly(on: root)
        addHCMStone(on: root)
        addHCMSoil(on: root)
        addHCMCloth(on: root)
        addHCMBase(on: root)
        addHCMShadow(on: root)
        polishSoftRoundPenSaltMossCrestMaterials(on: root)
    }

    private static func addHCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenSaltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCMStems(on root: SCNNode) {
        if root.childNode(withName: "htHCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenSaltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenSaltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCMBees(on root: SCNNode) {
        if root.childNode(withName: "htHCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenSaltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCMDew(on root: SCNNode) {
        if root.childNode(withName: "htHCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenSaltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenSaltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenSaltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCMStone(on root: SCNNode) {
        if root.childNode(withName: "htHCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenSaltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenSaltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenSaltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCMBase(on root: SCNNode) {
        if root.childNode(withName: "htHCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenSaltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenSaltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenSaltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
