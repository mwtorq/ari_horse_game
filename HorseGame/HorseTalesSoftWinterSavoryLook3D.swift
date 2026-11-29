import SceneKit
import UIKit

/// Soft HT SoftWinterSavory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterSavoryLook3D {

    static func applyAll(on root: SCNNode) {
        addWsvBlooms(on: root)
        addWsvStems(on: root)
        addWsvLeaves(on: root)
        addWsvBees(on: root)
        addWsvDew(on: root)
        addWsvGrass(on: root)
        addWsvButterfly(on: root)
        addWsvStone(on: root)
        addWsvSoil(on: root)
        addWsvCloth(on: root)
        addWsvBase(on: root)
        addWsvShadow(on: root)
        polishSoftWinterSavoryMaterials(on: root)
    }

    private static func addWsvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterSavoryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsvStems(on root: SCNNode) {
        if root.childNode(withName: "htWsvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterSavoryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterSavoryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsvBees(on root: SCNNode) {
        if root.childNode(withName: "htWsvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterSavoryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsvDew(on root: SCNNode) {
        if root.childNode(withName: "htWsvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterSavoryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsvGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterSavoryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterSavoryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsvStone(on root: SCNNode) {
        if root.childNode(withName: "htWsvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterSavoryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsvSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavorySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsvCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsvBase(on root: SCNNode) {
        if root.childNode(withName: "htWsvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsvShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterSavoryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
