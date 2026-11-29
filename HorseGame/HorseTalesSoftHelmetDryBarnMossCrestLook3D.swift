import SceneKit
import UIKit

/// Soft HT SoftHelmetDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDQBlooms(on: root)
        addIDQStems(on: root)
        addIDQLeaves(on: root)
        addIDQBees(on: root)
        addIDQDew(on: root)
        addIDQGrass(on: root)
        addIDQButterfly(on: root)
        addIDQStone(on: root)
        addIDQSoil(on: root)
        addIDQCloth(on: root)
        addIDQBase(on: root)
        addIDQShadow(on: root)
        polishSoftHelmetDryBarnMossCrestMaterials(on: root)
    }

    private static func addIDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDQStems(on root: SCNNode) {
        if root.childNode(withName: "htIDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDQBees(on root: SCNNode) {
        if root.childNode(withName: "htIDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDQDew(on root: SCNNode) {
        if root.childNode(withName: "htIDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDQStone(on root: SCNNode) {
        if root.childNode(withName: "htIDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDQBase(on root: SCNNode) {
        if root.childNode(withName: "htIDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
