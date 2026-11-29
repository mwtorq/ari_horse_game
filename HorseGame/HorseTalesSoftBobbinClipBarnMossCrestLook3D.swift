import SceneKit
import UIKit

/// Soft HT SoftBobbinClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEMBlooms(on: root)
        addKEMStems(on: root)
        addKEMLeaves(on: root)
        addKEMBees(on: root)
        addKEMDew(on: root)
        addKEMGrass(on: root)
        addKEMButterfly(on: root)
        addKEMStone(on: root)
        addKEMSoil(on: root)
        addKEMCloth(on: root)
        addKEMBase(on: root)
        addKEMShadow(on: root)
        polishSoftBobbinClipBarnMossCrestMaterials(on: root)
    }

    private static func addKEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEMStems(on root: SCNNode) {
        if root.childNode(withName: "htKEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEMBees(on root: SCNNode) {
        if root.childNode(withName: "htKEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEMDew(on root: SCNNode) {
        if root.childNode(withName: "htKEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEMStone(on root: SCNNode) {
        if root.childNode(withName: "htKEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEMBase(on root: SCNNode) {
        if root.childNode(withName: "htKEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
