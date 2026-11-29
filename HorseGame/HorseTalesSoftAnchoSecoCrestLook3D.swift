import SceneKit
import UIKit

/// Soft HT SoftAnchoSecoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnchoSecoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAntBlooms(on: root)
        addAntStems(on: root)
        addAntLeaves(on: root)
        addAntBees(on: root)
        addAntDew(on: root)
        addAntGrass(on: root)
        addAntButterfly(on: root)
        addAntStone(on: root)
        addAntSoil(on: root)
        addAntCloth(on: root)
        addAntBase(on: root)
        addAntShadow(on: root)
        polishSoftAnchoSecoCrestMaterials(on: root)
    }

    private static func addAntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnchoSecoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAntStems(on root: SCNNode) {
        if root.childNode(withName: "htAntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnchoSecoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnchoSecoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAntBees(on root: SCNNode) {
        if root.childNode(withName: "htAntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnchoSecoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAntDew(on root: SCNNode) {
        if root.childNode(withName: "htAntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnchoSecoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAntGrass(on root: SCNNode) {
        if root.childNode(withName: "htAntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnchoSecoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnchoSecoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAntStone(on root: SCNNode) {
        if root.childNode(withName: "htAntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnchoSecoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAntSoil(on root: SCNNode) {
        if root.childNode(withName: "htAntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoSecoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAntCloth(on root: SCNNode) {
        if root.childNode(withName: "htAntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoSecoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAntBase(on root: SCNNode) {
        if root.childNode(withName: "htAntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoSecoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAntShadow(on root: SCNNode) {
        if root.childNode(withName: "htAntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoSecoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnchoSecoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
