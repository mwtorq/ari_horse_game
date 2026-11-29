import SceneKit
import UIKit

/// Soft HT SoftCableLubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableLubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTHBlooms(on: root)
        addCTHStems(on: root)
        addCTHLeaves(on: root)
        addCTHBees(on: root)
        addCTHDew(on: root)
        addCTHGrass(on: root)
        addCTHButterfly(on: root)
        addCTHStone(on: root)
        addCTHSoil(on: root)
        addCTHCloth(on: root)
        addCTHBase(on: root)
        addCTHShadow(on: root)
        polishSoftCableLubeMossCrestMaterials(on: root)
    }

    private static func addCTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableLubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTHStems(on root: SCNNode) {
        if root.childNode(withName: "htCTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableLubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableLubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTHBees(on root: SCNNode) {
        if root.childNode(withName: "htCTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableLubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTHDew(on root: SCNNode) {
        if root.childNode(withName: "htCTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableLubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableLubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableLubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTHStone(on root: SCNNode) {
        if root.childNode(withName: "htCTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableLubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTHBase(on root: SCNNode) {
        if root.childNode(withName: "htCTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableLubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
