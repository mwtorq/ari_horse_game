import SceneKit
import UIKit

/// Soft HT SoftBeanRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeanRowLook3D {

    static func applyAll(on root: SCNNode) {
        addSbnBlooms(on: root)
        addSbnStems(on: root)
        addSbnLeaves(on: root)
        addSbnBees(on: root)
        addSbnDew(on: root)
        addSbnGrass(on: root)
        addSbnButterfly(on: root)
        addSbnStone(on: root)
        addSbnSoil(on: root)
        addSbnCloth(on: root)
        addSbnBase(on: root)
        addSbnShadow(on: root)
        polishSoftBeanRowMaterials(on: root)
    }

    private static func addSbnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeanRowBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbnStems(on root: SCNNode) {
        if root.childNode(withName: "htSbnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeanRowStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeanRowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbnBees(on root: SCNNode) {
        if root.childNode(withName: "htSbnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeanRowBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbnDew(on root: SCNNode) {
        if root.childNode(withName: "htSbnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeanRowDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeanRowGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeanRowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbnStone(on root: SCNNode) {
        if root.childNode(withName: "htSbnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeanRowStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeanRowSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeanRowCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbnBase(on root: SCNNode) {
        if root.childNode(withName: "htSbnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeanRowBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeanRowShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeanRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
