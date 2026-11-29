import SceneKit
import UIKit

/// Soft HT SoftWeightClothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeightClothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKOBlooms(on: root)
        addGKOStems(on: root)
        addGKOLeaves(on: root)
        addGKOBees(on: root)
        addGKODew(on: root)
        addGKOGrass(on: root)
        addGKOButterfly(on: root)
        addGKOStone(on: root)
        addGKOSoil(on: root)
        addGKOCloth(on: root)
        addGKOBase(on: root)
        addGKOShadow(on: root)
        polishSoftWeightClothBarnMossCrestMaterials(on: root)
    }

    private static func addGKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeightClothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKOStems(on root: SCNNode) {
        if root.childNode(withName: "htGKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeightClothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeightClothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKOBees(on root: SCNNode) {
        if root.childNode(withName: "htGKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeightClothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKODew(on root: SCNNode) {
        if root.childNode(withName: "htGKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeightClothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeightClothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeightClothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKOStone(on root: SCNNode) {
        if root.childNode(withName: "htGKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeightClothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeightClothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeightClothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKOBase(on root: SCNNode) {
        if root.childNode(withName: "htGKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeightClothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeightClothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeightClothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
