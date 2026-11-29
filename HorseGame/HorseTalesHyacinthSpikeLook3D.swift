import SceneKit
import UIKit

/// Soft HT HyacinthSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHyacinthSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addHysBlooms(on: root)
        addHysStems(on: root)
        addHysLeaves(on: root)
        addHysBees(on: root)
        addHysDew(on: root)
        addHysGrass(on: root)
        addHysButterfly(on: root)
        addHysStone(on: root)
        addHysSoil(on: root)
        addHysCloth(on: root)
        addHysBase(on: root)
        addHysShadow(on: root)
        polishHyacinthSpikeMaterials(on: root)
    }

    private static func addHysBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHysBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.hyacinthSpikeBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.22, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHysStems(on root: SCNNode) {
        if root.childNode(withName: "htHysStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.hyacinthSpikeStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.11, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHysLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHysLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.hyacinthSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6000000000000001 + Float(i) * 0.12, 0.25, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHysBees(on root: SCNNode) {
        if root.childNode(withName: "htHysBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.hyacinthSpikeBee(index: i)
            b.position = SCNVector3(p.x + -0.45000000000000007 + Float(i) * 0.12, 0.32, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHysDew(on root: SCNNode) {
        if root.childNode(withName: "htHysDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.hyacinthSpikeDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.12, p.z + 0.39999999999999997)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHysGrass(on root: SCNNode) {
        if root.childNode(withName: "htHysGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.hyacinthSpikeGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.24, p.z + 0.24999999999999997)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHysButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHysButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.hyacinthSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHysStone(on root: SCNNode) {
        if root.childNode(withName: "htHysStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.hyacinthSpikeStone(index: i)
            st.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHysSoil(on root: SCNNode) {
        if root.childNode(withName: "htHysSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.hyacinthSpikeSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + 0.39999999999999997)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addHysCloth(on root: SCNNode) {
        if root.childNode(withName: "htHysCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.hyacinthSpikeCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + 0.39999999999999997)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHysBase(on root: SCNNode) {
        if root.childNode(withName: "htHysBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.hyacinthSpikeBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + 0.39999999999999997)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHysShadow(on root: SCNNode) {
        if root.childNode(withName: "htHysShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHysShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.hyacinthSpikeShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + 0.39999999999999997)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHyacinthSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
