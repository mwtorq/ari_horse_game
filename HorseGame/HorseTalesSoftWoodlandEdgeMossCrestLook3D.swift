import SceneKit
import UIKit

/// Soft HT SoftWoodlandEdgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodlandEdgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQVBlooms(on: root)
        addAQVStems(on: root)
        addAQVLeaves(on: root)
        addAQVBees(on: root)
        addAQVDew(on: root)
        addAQVGrass(on: root)
        addAQVButterfly(on: root)
        addAQVStone(on: root)
        addAQVSoil(on: root)
        addAQVCloth(on: root)
        addAQVBase(on: root)
        addAQVShadow(on: root)
        polishSoftWoodlandEdgeMossCrestMaterials(on: root)
    }

    private static func addAQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodlandEdgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQVStems(on root: SCNNode) {
        if root.childNode(withName: "htAQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodlandEdgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodlandEdgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQVBees(on root: SCNNode) {
        if root.childNode(withName: "htAQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodlandEdgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQVDew(on root: SCNNode) {
        if root.childNode(withName: "htAQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodlandEdgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodlandEdgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodlandEdgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQVStone(on root: SCNNode) {
        if root.childNode(withName: "htAQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodlandEdgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodlandEdgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodlandEdgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQVBase(on root: SCNNode) {
        if root.childNode(withName: "htAQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodlandEdgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodlandEdgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodlandEdgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
