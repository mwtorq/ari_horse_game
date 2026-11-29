import SceneKit
import UIKit

/// Soft HT SoftBarley accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarleyLook3D {

    static func applyAll(on root: SCNNode) {
        addSblBlooms(on: root)
        addSblStems(on: root)
        addSblLeaves(on: root)
        addSblBees(on: root)
        addSblDew(on: root)
        addSblGrass(on: root)
        addSblButterfly(on: root)
        addSblStone(on: root)
        addSblSoil(on: root)
        addSblCloth(on: root)
        addSblBase(on: root)
        addSblShadow(on: root)
        polishSoftBarleyMaterials(on: root)
    }

    private static func addSblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarleyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSblStems(on root: SCNNode) {
        if root.childNode(withName: "htSblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarleyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarleyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSblBees(on root: SCNNode) {
        if root.childNode(withName: "htSblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarleyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSblDew(on root: SCNNode) {
        if root.childNode(withName: "htSblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarleyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSblGrass(on root: SCNNode) {
        if root.childNode(withName: "htSblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarleyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarleyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSblStone(on root: SCNNode) {
        if root.childNode(withName: "htSblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarleyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSblSoil(on root: SCNNode) {
        if root.childNode(withName: "htSblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarleySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSblCloth(on root: SCNNode) {
        if root.childNode(withName: "htSblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarleyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSblBase(on root: SCNNode) {
        if root.childNode(withName: "htSblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarleyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSblShadow(on root: SCNNode) {
        if root.childNode(withName: "htSblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSblShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarleyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarleyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
