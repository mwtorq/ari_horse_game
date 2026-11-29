import SceneKit
import UIKit

/// Soft HT SoftPlasticShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasticShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGBBlooms(on: root)
        addCGBStems(on: root)
        addCGBLeaves(on: root)
        addCGBBees(on: root)
        addCGBDew(on: root)
        addCGBGrass(on: root)
        addCGBButterfly(on: root)
        addCGBStone(on: root)
        addCGBSoil(on: root)
        addCGBCloth(on: root)
        addCGBBase(on: root)
        addCGBShadow(on: root)
        polishSoftPlasticShoeMossCrestMaterials(on: root)
    }

    private static func addCGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasticShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGBStems(on root: SCNNode) {
        if root.childNode(withName: "htCGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasticShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasticShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGBBees(on root: SCNNode) {
        if root.childNode(withName: "htCGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasticShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGBDew(on root: SCNNode) {
        if root.childNode(withName: "htCGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasticShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasticShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasticShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGBStone(on root: SCNNode) {
        if root.childNode(withName: "htCGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasticShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGBBase(on root: SCNNode) {
        if root.childNode(withName: "htCGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasticShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
