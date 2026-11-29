import SceneKit
import UIKit

/// Soft HT MothLantern accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMothLanternLook3D {

    static func applyAll(on root: SCNNode) {
        addMlnBlooms(on: root)
        addMlnStems(on: root)
        addMlnLeaves(on: root)
        addMlnBees(on: root)
        addMlnDew(on: root)
        addMlnGrass(on: root)
        addMlnButterfly(on: root)
        addMlnStone(on: root)
        addMlnSoil(on: root)
        addMlnCloth(on: root)
        addMlnBase(on: root)
        addMlnShadow(on: root)
        polishMothLanternMaterials(on: root)
    }

    private static func addMlnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMlnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.mothLanternBloom(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.35, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlnStems(on root: SCNNode) {
        if root.childNode(withName: "htMlnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.mothLanternStem(index: i)
            st.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.18, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMlnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.mothLanternLeaf(index: i)
            l.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.38, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMlnBees(on root: SCNNode) {
        if root.childNode(withName: "htMlnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mothLanternBee(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.45, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlnDew(on root: SCNNode) {
        if root.childNode(withName: "htMlnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mothLanternDew(index: i)
            d.position = SCNVector3(p.x + -0.4 + Float(i) * 0.08, 0.2, p.z + 0.6000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMlnGrass(on root: SCNNode) {
        if root.childNode(withName: "htMlnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.mothLanternGrass(index: i)
            g.position = SCNVector3(p.x + -0.55 + Float(i) * 0.1, 0.37, p.z + 0.45000000000000007)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMlnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMlnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.mothLanternButterfly(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.2, 0.51, p.z + 0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlnStone(on root: SCNNode) {
        if root.childNode(withName: "htMlnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.mothLanternStone(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i) * 0.18, 0.05, p.z + 0.7000000000000001)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlnSoil(on root: SCNNode) {
        if root.childNode(withName: "htMlnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.mothLanternSoil()
        so.position = SCNVector3(p.x + -0.30000000000000004, 0.03, p.z + 0.6000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMlnCloth(on root: SCNNode) {
        if root.childNode(withName: "htMlnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mothLanternCloth()
        c.position = SCNVector3(p.x + -0.30000000000000004, 0.04, p.z + 0.6000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMlnBase(on root: SCNNode) {
        if root.childNode(withName: "htMlnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mothLanternBase()
        b.position = SCNVector3(p.x + -0.30000000000000004, 0.01, p.z + 0.6000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMlnShadow(on root: SCNNode) {
        if root.childNode(withName: "htMlnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlnShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mothLanternShadow()
        sh.position = SCNVector3(p.x + -0.30000000000000004, 0.005, p.z + 0.6000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMothLanternMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
