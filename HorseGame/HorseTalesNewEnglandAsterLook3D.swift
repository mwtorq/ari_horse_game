import SceneKit
import UIKit

/// Soft HT NewEnglandAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesNewEnglandAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addNeaBlooms(on: root)
        addNeaStems(on: root)
        addNeaLeaves(on: root)
        addNeaBees(on: root)
        addNeaDew(on: root)
        addNeaGrass(on: root)
        addNeaButterfly(on: root)
        addNeaStone(on: root)
        addNeaSoil(on: root)
        addNeaCloth(on: root)
        addNeaBase(on: root)
        addNeaShadow(on: root)
        polishNewEnglandAsterMaterials(on: root)
    }

    private static func addNeaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNeaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.newEnglandAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.18, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeaStems(on root: SCNNode) {
        if root.childNode(withName: "htNeaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.newEnglandAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.09, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNeaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNeaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.newEnglandAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.21, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNeaBees(on root: SCNNode) {
        if root.childNode(withName: "htNeaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.newEnglandAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.28, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeaDew(on root: SCNNode) {
        if root.childNode(withName: "htNeaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.newEnglandAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.1, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNeaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNeaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.newEnglandAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.2, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNeaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNeaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.newEnglandAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.34, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeaStone(on root: SCNNode) {
        if root.childNode(withName: "htNeaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.newEnglandAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNeaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNeaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.newEnglandAsterSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addNeaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNeaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.newEnglandAsterCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addNeaBase(on root: SCNNode) {
        if root.childNode(withName: "htNeaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.newEnglandAsterBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addNeaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNeaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.newEnglandAsterShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishNewEnglandAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
