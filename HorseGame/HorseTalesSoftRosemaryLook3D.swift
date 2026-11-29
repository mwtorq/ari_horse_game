import SceneKit
import UIKit

/// Soft HT SoftRosemary accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosemaryLook3D {

    static func applyAll(on root: SCNNode) {
        addSrmBlooms(on: root)
        addSrmStems(on: root)
        addSrmLeaves(on: root)
        addSrmBees(on: root)
        addSrmDew(on: root)
        addSrmGrass(on: root)
        addSrmButterfly(on: root)
        addSrmStone(on: root)
        addSrmSoil(on: root)
        addSrmCloth(on: root)
        addSrmBase(on: root)
        addSrmShadow(on: root)
        polishSoftRosemaryMaterials(on: root)
    }

    private static func addSrmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosemaryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrmStems(on root: SCNNode) {
        if root.childNode(withName: "htSrmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosemaryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosemaryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrmBees(on root: SCNNode) {
        if root.childNode(withName: "htSrmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosemaryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrmDew(on root: SCNNode) {
        if root.childNode(withName: "htSrmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosemaryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosemaryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosemaryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrmStone(on root: SCNNode) {
        if root.childNode(withName: "htSrmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosemaryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosemarySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosemaryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrmBase(on root: SCNNode) {
        if root.childNode(withName: "htSrmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosemaryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosemaryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosemaryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
