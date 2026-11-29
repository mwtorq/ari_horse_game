import SceneKit
import UIKit

/// Soft HT SoftPlantainWeedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainWeedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPwbBlooms(on: root)
        addPwbStems(on: root)
        addPwbLeaves(on: root)
        addPwbBees(on: root)
        addPwbDew(on: root)
        addPwbGrass(on: root)
        addPwbButterfly(on: root)
        addPwbStone(on: root)
        addPwbSoil(on: root)
        addPwbCloth(on: root)
        addPwbBase(on: root)
        addPwbShadow(on: root)
        polishSoftPlantainWeedBloomMaterials(on: root)
    }

    private static func addPwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainWeedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwbStems(on root: SCNNode) {
        if root.childNode(withName: "htPwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainWeedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainWeedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwbBees(on root: SCNNode) {
        if root.childNode(withName: "htPwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainWeedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwbDew(on root: SCNNode) {
        if root.childNode(withName: "htPwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainWeedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainWeedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainWeedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwbStone(on root: SCNNode) {
        if root.childNode(withName: "htPwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainWeedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwbBase(on root: SCNNode) {
        if root.childNode(withName: "htPwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainWeedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
