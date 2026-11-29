import SceneKit
import UIKit

/// Soft HT SoftSavoryBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSavoryBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSvxBlooms(on: root)
        addSvxStems(on: root)
        addSvxLeaves(on: root)
        addSvxBees(on: root)
        addSvxDew(on: root)
        addSvxGrass(on: root)
        addSvxButterfly(on: root)
        addSvxStone(on: root)
        addSvxSoil(on: root)
        addSvxCloth(on: root)
        addSvxBase(on: root)
        addSvxShadow(on: root)
        polishSoftSavoryBloomMaterials(on: root)
    }

    private static func addSvxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSavoryBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvxStems(on root: SCNNode) {
        if root.childNode(withName: "htSvxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSavoryBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSavoryBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvxBees(on root: SCNNode) {
        if root.childNode(withName: "htSvxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSavoryBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvxDew(on root: SCNNode) {
        if root.childNode(withName: "htSvxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSavoryBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSavoryBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSavoryBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvxStone(on root: SCNNode) {
        if root.childNode(withName: "htSvxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSavoryBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvxBase(on root: SCNNode) {
        if root.childNode(withName: "htSvxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSavoryBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
