import SceneKit
import UIKit

/// Soft HT SoftWatermelon accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatermelonLook3D {

    static func applyAll(on root: SCNNode) {
        addSwmBlooms(on: root)
        addSwmStems(on: root)
        addSwmLeaves(on: root)
        addSwmBees(on: root)
        addSwmDew(on: root)
        addSwmGrass(on: root)
        addSwmButterfly(on: root)
        addSwmStone(on: root)
        addSwmSoil(on: root)
        addSwmCloth(on: root)
        addSwmBase(on: root)
        addSwmShadow(on: root)
        polishSoftWatermelonMaterials(on: root)
    }

    private static func addSwmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatermelonBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwmStems(on root: SCNNode) {
        if root.childNode(withName: "htSwmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatermelonStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatermelonLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwmBees(on root: SCNNode) {
        if root.childNode(withName: "htSwmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatermelonBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwmDew(on root: SCNNode) {
        if root.childNode(withName: "htSwmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatermelonDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatermelonGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatermelonButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwmStone(on root: SCNNode) {
        if root.childNode(withName: "htSwmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatermelonStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatermelonSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatermelonCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwmBase(on root: SCNNode) {
        if root.childNode(withName: "htSwmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatermelonBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatermelonShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatermelonMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
