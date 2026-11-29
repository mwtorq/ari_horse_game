import SceneKit
import UIKit

/// Soft HT SoftSummerSavoryBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerSavoryBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSsxBlooms(on: root)
        addSsxStems(on: root)
        addSsxLeaves(on: root)
        addSsxBees(on: root)
        addSsxDew(on: root)
        addSsxGrass(on: root)
        addSsxButterfly(on: root)
        addSsxStone(on: root)
        addSsxSoil(on: root)
        addSsxCloth(on: root)
        addSsxBase(on: root)
        addSsxShadow(on: root)
        polishSoftSummerSavoryBloomMaterials(on: root)
    }

    private static func addSsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerSavoryBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsxStems(on root: SCNNode) {
        if root.childNode(withName: "htSsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerSavoryBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerSavoryBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsxBees(on root: SCNNode) {
        if root.childNode(withName: "htSsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerSavoryBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsxDew(on root: SCNNode) {
        if root.childNode(withName: "htSsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerSavoryBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerSavoryBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerSavoryBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsxStone(on root: SCNNode) {
        if root.childNode(withName: "htSsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerSavoryBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsxBase(on root: SCNNode) {
        if root.childNode(withName: "htSsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerSavoryBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
