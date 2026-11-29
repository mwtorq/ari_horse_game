import SceneKit
import UIKit

/// Soft HT SoftPlantain accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainLook3D {

    static func applyAll(on root: SCNNode) {
        addPlnBlooms(on: root)
        addPlnStems(on: root)
        addPlnLeaves(on: root)
        addPlnBees(on: root)
        addPlnDew(on: root)
        addPlnGrass(on: root)
        addPlnButterfly(on: root)
        addPlnStone(on: root)
        addPlnSoil(on: root)
        addPlnCloth(on: root)
        addPlnBase(on: root)
        addPlnShadow(on: root)
        polishSoftPlantainMaterials(on: root)
    }

    private static func addPlnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlnStems(on root: SCNNode) {
        if root.childNode(withName: "htPlnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlnBees(on root: SCNNode) {
        if root.childNode(withName: "htPlnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlnDew(on root: SCNNode) {
        if root.childNode(withName: "htPlnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlnGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlnStone(on root: SCNNode) {
        if root.childNode(withName: "htPlnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlnSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlnCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlnBase(on root: SCNNode) {
        if root.childNode(withName: "htPlnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlnShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
