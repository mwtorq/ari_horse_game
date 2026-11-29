import SceneKit
import UIKit

/// Soft HT SoftFlowstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZsjBlooms(on: root)
        addZsjStems(on: root)
        addZsjLeaves(on: root)
        addZsjBees(on: root)
        addZsjDew(on: root)
        addZsjGrass(on: root)
        addZsjButterfly(on: root)
        addZsjStone(on: root)
        addZsjSoil(on: root)
        addZsjCloth(on: root)
        addZsjBase(on: root)
        addZsjShadow(on: root)
        polishSoftFlowstoneMossCrestMaterials(on: root)
    }

    private static func addZsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsjStems(on root: SCNNode) {
        if root.childNode(withName: "htZsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZsjBees(on root: SCNNode) {
        if root.childNode(withName: "htZsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsjDew(on root: SCNNode) {
        if root.childNode(withName: "htZsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htZsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZsjStone(on root: SCNNode) {
        if root.childNode(withName: "htZsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htZsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htZsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsjBase(on root: SCNNode) {
        if root.childNode(withName: "htZsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htZsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZsjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
