import SceneKit
import UIKit

/// Soft HT SoftSyntheticSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSyntheticSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXVBlooms(on: root)
        addAXVStems(on: root)
        addAXVLeaves(on: root)
        addAXVBees(on: root)
        addAXVDew(on: root)
        addAXVGrass(on: root)
        addAXVButterfly(on: root)
        addAXVStone(on: root)
        addAXVSoil(on: root)
        addAXVCloth(on: root)
        addAXVBase(on: root)
        addAXVShadow(on: root)
        polishSoftSyntheticSaddleMossCrestMaterials(on: root)
    }

    private static func addAXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSyntheticSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXVStems(on root: SCNNode) {
        if root.childNode(withName: "htAXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSyntheticSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSyntheticSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXVBees(on root: SCNNode) {
        if root.childNode(withName: "htAXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSyntheticSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXVDew(on root: SCNNode) {
        if root.childNode(withName: "htAXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSyntheticSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSyntheticSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSyntheticSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXVStone(on root: SCNNode) {
        if root.childNode(withName: "htAXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSyntheticSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyntheticSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyntheticSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXVBase(on root: SCNNode) {
        if root.childNode(withName: "htAXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyntheticSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyntheticSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSyntheticSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
