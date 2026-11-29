import SceneKit
import UIKit

/// Soft HT SoftWinterSavoryBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterSavoryBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addWsbBlooms(on: root)
        addWsbStems(on: root)
        addWsbLeaves(on: root)
        addWsbBees(on: root)
        addWsbDew(on: root)
        addWsbGrass(on: root)
        addWsbButterfly(on: root)
        addWsbStone(on: root)
        addWsbSoil(on: root)
        addWsbCloth(on: root)
        addWsbBase(on: root)
        addWsbShadow(on: root)
        polishSoftWinterSavoryBloomMaterials(on: root)
    }

    private static func addWsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterSavoryBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsbStems(on root: SCNNode) {
        if root.childNode(withName: "htWsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterSavoryBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterSavoryBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsbBees(on root: SCNNode) {
        if root.childNode(withName: "htWsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterSavoryBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsbDew(on root: SCNNode) {
        if root.childNode(withName: "htWsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterSavoryBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterSavoryBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterSavoryBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsbStone(on root: SCNNode) {
        if root.childNode(withName: "htWsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterSavoryBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsbBase(on root: SCNNode) {
        if root.childNode(withName: "htWsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterSavoryBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
