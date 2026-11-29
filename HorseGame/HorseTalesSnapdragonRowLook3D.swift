import SceneKit
import UIKit

/// Soft HT SnapdragonRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSnapdragonRowLook3D {

    static func applyAll(on root: SCNNode) {
        addSdrBlooms(on: root)
        addSdrStems(on: root)
        addSdrLeaves(on: root)
        addSdrBees(on: root)
        addSdrDew(on: root)
        addSdrGrass(on: root)
        addSdrButterfly(on: root)
        addSdrStone(on: root)
        addSdrSoil(on: root)
        addSdrCloth(on: root)
        addSdrBase(on: root)
        addSdrShadow(on: root)
        polishSnapdragonRowMaterials(on: root)
    }

    private static func addSdrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.snapdragonRowBloom(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.25, p.z + -0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdrStems(on root: SCNNode) {
        if root.childNode(withName: "htSdrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.snapdragonRowStem(index: i)
            st.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.12, p.z + -0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.snapdragonRowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.28, p.z + -0.7000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdrBees(on root: SCNNode) {
        if root.childNode(withName: "htSdrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.snapdragonRowBee(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.12, 0.35, p.z + -0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdrDew(on root: SCNNode) {
        if root.childNode(withName: "htSdrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.snapdragonRowDew(index: i)
            d.position = SCNVector3(p.x + -0.2 + Float(i) * 0.08, 0.14, p.z + -0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.snapdragonRowGrass(index: i)
            g.position = SCNVector3(p.x + -0.35 + Float(i) * 0.1, 0.27, p.z + -0.75)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.snapdragonRowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.1 + Float(i) * 0.2, 0.41, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdrStone(on root: SCNNode) {
        if root.childNode(withName: "htSdrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.snapdragonRowStone(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i) * 0.18, 0.05, p.z + -0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.snapdragonRowSoil()
        so.position = SCNVector3(p.x + -0.1, 0.03, p.z + -0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSdrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.snapdragonRowCloth()
        c.position = SCNVector3(p.x + -0.1, 0.04, p.z + -0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSdrBase(on root: SCNNode) {
        if root.childNode(withName: "htSdrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.snapdragonRowBase()
        b.position = SCNVector3(p.x + -0.1, 0.01, p.z + -0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSdrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.snapdragonRowShadow()
        sh.position = SCNVector3(p.x + -0.1, 0.005, p.z + -0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSnapdragonRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
