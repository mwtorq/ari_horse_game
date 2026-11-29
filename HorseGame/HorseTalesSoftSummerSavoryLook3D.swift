import SceneKit
import UIKit

/// Soft HT SoftSummerSavory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerSavoryLook3D {

    static func applyAll(on root: SCNNode) {
        addSsvBlooms(on: root)
        addSsvStems(on: root)
        addSsvLeaves(on: root)
        addSsvBees(on: root)
        addSsvDew(on: root)
        addSsvGrass(on: root)
        addSsvButterfly(on: root)
        addSsvStone(on: root)
        addSsvSoil(on: root)
        addSsvCloth(on: root)
        addSsvBase(on: root)
        addSsvShadow(on: root)
        polishSoftSummerSavoryMaterials(on: root)
    }

    private static func addSsvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerSavoryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsvStems(on root: SCNNode) {
        if root.childNode(withName: "htSsvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerSavoryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerSavoryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsvBees(on root: SCNNode) {
        if root.childNode(withName: "htSsvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerSavoryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsvDew(on root: SCNNode) {
        if root.childNode(withName: "htSsvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerSavoryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerSavoryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerSavoryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsvStone(on root: SCNNode) {
        if root.childNode(withName: "htSsvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerSavoryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavorySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsvBase(on root: SCNNode) {
        if root.childNode(withName: "htSsvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerSavoryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
