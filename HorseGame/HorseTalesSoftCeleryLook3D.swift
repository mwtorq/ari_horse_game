import SceneKit
import UIKit

/// Soft HT SoftCelery accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCeleryLook3D {

    static func applyAll(on root: SCNNode) {
        addSceBlooms(on: root)
        addSceStems(on: root)
        addSceLeaves(on: root)
        addSceBees(on: root)
        addSceDew(on: root)
        addSceGrass(on: root)
        addSceButterfly(on: root)
        addSceStone(on: root)
        addSceSoil(on: root)
        addSceCloth(on: root)
        addSceBase(on: root)
        addSceShadow(on: root)
        polishSoftCeleryMaterials(on: root)
    }

    private static func addSceBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSceBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCeleryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSceStems(on root: SCNNode) {
        if root.childNode(withName: "htSceStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCeleryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSceLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSceLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCeleryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSceBees(on root: SCNNode) {
        if root.childNode(withName: "htSceBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCeleryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSceDew(on root: SCNNode) {
        if root.childNode(withName: "htSceDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCeleryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSceGrass(on root: SCNNode) {
        if root.childNode(withName: "htSceGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCeleryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSceButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSceButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCeleryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSceStone(on root: SCNNode) {
        if root.childNode(withName: "htSceStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCeleryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSceSoil(on root: SCNNode) {
        if root.childNode(withName: "htSceSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCelerySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSceCloth(on root: SCNNode) {
        if root.childNode(withName: "htSceCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCeleryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSceBase(on root: SCNNode) {
        if root.childNode(withName: "htSceBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCeleryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSceShadow(on root: SCNNode) {
        if root.childNode(withName: "htSceShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSceShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCeleryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCeleryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
