import SceneKit
import UIKit

/// Soft HT SoftBoneMealBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoneMealBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQLBlooms(on: root)
        addDQLStems(on: root)
        addDQLLeaves(on: root)
        addDQLBees(on: root)
        addDQLDew(on: root)
        addDQLGrass(on: root)
        addDQLButterfly(on: root)
        addDQLStone(on: root)
        addDQLSoil(on: root)
        addDQLCloth(on: root)
        addDQLBase(on: root)
        addDQLShadow(on: root)
        polishSoftBoneMealBagMossCrestMaterials(on: root)
    }

    private static func addDQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoneMealBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQLStems(on root: SCNNode) {
        if root.childNode(withName: "htDQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoneMealBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoneMealBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQLBees(on root: SCNNode) {
        if root.childNode(withName: "htDQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoneMealBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQLDew(on root: SCNNode) {
        if root.childNode(withName: "htDQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoneMealBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoneMealBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoneMealBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQLStone(on root: SCNNode) {
        if root.childNode(withName: "htDQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoneMealBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoneMealBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoneMealBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQLBase(on root: SCNNode) {
        if root.childNode(withName: "htDQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoneMealBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoneMealBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoneMealBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
