import SceneKit
import UIKit

/// Soft HT SoftCuttingSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuttingSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXQBlooms(on: root)
        addAXQStems(on: root)
        addAXQLeaves(on: root)
        addAXQBees(on: root)
        addAXQDew(on: root)
        addAXQGrass(on: root)
        addAXQButterfly(on: root)
        addAXQStone(on: root)
        addAXQSoil(on: root)
        addAXQCloth(on: root)
        addAXQBase(on: root)
        addAXQShadow(on: root)
        polishSoftCuttingSaddleMossCrestMaterials(on: root)
    }

    private static func addAXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuttingSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXQStems(on root: SCNNode) {
        if root.childNode(withName: "htAXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuttingSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuttingSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXQBees(on root: SCNNode) {
        if root.childNode(withName: "htAXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuttingSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXQDew(on root: SCNNode) {
        if root.childNode(withName: "htAXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuttingSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuttingSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuttingSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXQStone(on root: SCNNode) {
        if root.childNode(withName: "htAXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuttingSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXQBase(on root: SCNNode) {
        if root.childNode(withName: "htAXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuttingSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
