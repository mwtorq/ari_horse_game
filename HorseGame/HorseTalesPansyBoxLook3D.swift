import SceneKit
import UIKit

/// Soft HT PansyBox accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPansyBoxLook3D {

    static func applyAll(on root: SCNNode) {
        addPanBlooms(on: root)
        addPanStems(on: root)
        addPanLeaves(on: root)
        addPanBees(on: root)
        addPanDew(on: root)
        addPanGrass(on: root)
        addPanButterfly(on: root)
        addPanStone(on: root)
        addPanSoil(on: root)
        addPanCloth(on: root)
        addPanBase(on: root)
        addPanShadow(on: root)
        polishPansyBoxMaterials(on: root)
    }

    private static func addPanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.pansyBoxBloom(index: i)
            b.position = SCNVector3(p.x + -1.1 + Float(i % 4) * 0.12, 0.18, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPanStems(on root: SCNNode) {
        if root.childNode(withName: "htPanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.pansyBoxStem(index: i)
            s.position = SCNVector3(p.x + -1.1 + Float(i % 4) * 0.12, 0.08, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.pansyBoxLeaf(index: i)
            l.position = SCNVector3(p.x + -1.1500000000000001 + Float(i) * 0.12, 0.07, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPanBees(on root: SCNNode) {
        if root.childNode(withName: "htPanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.pansyBoxBee(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i) * 0.12, 0.32, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPanDew(on root: SCNNode) {
        if root.childNode(withName: "htPanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.pansyBoxDew(index: i)
            d.position = SCNVector3(p.x + -1.05 + Float(i) * 0.08, 0.16, p.z + 0.39999999999999997)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPanGrass(on root: SCNNode) {
        if root.childNode(withName: "htPanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.pansyBoxGrass(index: i)
            g.position = SCNVector3(p.x + -1.2000000000000002 + Float(i) * 0.1, 0.1, p.z + 0.24999999999999997)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.pansyBoxButterfly(index: i)
            b.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.2, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPanStone(on root: SCNNode) {
        if root.childNode(withName: "htPanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.pansyBoxStone(index: i)
            s.position = SCNVector3(p.x + -1.25 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPanSoil(on root: SCNNode) {
        if root.childNode(withName: "htPanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.pansyBoxSoil()
        s.position = SCNVector3(p.x + -0.9500000000000001, 0.03, p.z + 0.39999999999999997)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPanCloth(on root: SCNNode) {
        if root.childNode(withName: "htPanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.pansyBoxCloth()
        c.position = SCNVector3(p.x + -0.9500000000000001, 0.04, p.z + 0.39999999999999997)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPanBase(on root: SCNNode) {
        if root.childNode(withName: "htPanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.pansyBoxBase()
        b.position = SCNVector3(p.x + -0.9500000000000001, 0.01, p.z + 0.39999999999999997)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPanShadow(on root: SCNNode) {
        if root.childNode(withName: "htPanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPanShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.pansyBoxShadow()
        sh.position = SCNVector3(p.x + -0.9500000000000001, 0.005, p.z + 0.39999999999999997)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPansyBoxMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
