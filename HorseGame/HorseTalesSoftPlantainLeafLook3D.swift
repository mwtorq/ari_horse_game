import SceneKit
import UIKit

/// Soft HT SoftPlantainLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPllBlooms(on: root)
        addPllStems(on: root)
        addPllLeaves(on: root)
        addPllBees(on: root)
        addPllDew(on: root)
        addPllGrass(on: root)
        addPllButterfly(on: root)
        addPllStone(on: root)
        addPllSoil(on: root)
        addPllCloth(on: root)
        addPllBase(on: root)
        addPllShadow(on: root)
        polishSoftPlantainLeafMaterials(on: root)
    }

    private static func addPllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPllStems(on root: SCNNode) {
        if root.childNode(withName: "htPllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPllBees(on root: SCNNode) {
        if root.childNode(withName: "htPllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPllDew(on root: SCNNode) {
        if root.childNode(withName: "htPllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPllGrass(on root: SCNNode) {
        if root.childNode(withName: "htPllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPllStone(on root: SCNNode) {
        if root.childNode(withName: "htPllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPllSoil(on root: SCNNode) {
        if root.childNode(withName: "htPllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPllCloth(on root: SCNNode) {
        if root.childNode(withName: "htPllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPllBase(on root: SCNNode) {
        if root.childNode(withName: "htPllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPllShadow(on root: SCNNode) {
        if root.childNode(withName: "htPllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPllShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlantainLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
