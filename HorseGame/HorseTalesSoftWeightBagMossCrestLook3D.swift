import SceneKit
import UIKit

/// Soft HT SoftWeightBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeightBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNVBlooms(on: root)
        addCNVStems(on: root)
        addCNVLeaves(on: root)
        addCNVBees(on: root)
        addCNVDew(on: root)
        addCNVGrass(on: root)
        addCNVButterfly(on: root)
        addCNVStone(on: root)
        addCNVSoil(on: root)
        addCNVCloth(on: root)
        addCNVBase(on: root)
        addCNVShadow(on: root)
        polishSoftWeightBagMossCrestMaterials(on: root)
    }

    private static func addCNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeightBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNVStems(on root: SCNNode) {
        if root.childNode(withName: "htCNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeightBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeightBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNVBees(on root: SCNNode) {
        if root.childNode(withName: "htCNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeightBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNVDew(on root: SCNNode) {
        if root.childNode(withName: "htCNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeightBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeightBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeightBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNVStone(on root: SCNNode) {
        if root.childNode(withName: "htCNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeightBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeightBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeightBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNVBase(on root: SCNNode) {
        if root.childNode(withName: "htCNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeightBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeightBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeightBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
