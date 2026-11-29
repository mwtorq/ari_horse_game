import SceneKit
import UIKit

/// Soft HT Monkeyflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMonkeyflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addMkfBlooms(on: root)
        addMkfStems(on: root)
        addMkfLeaves(on: root)
        addMkfBees(on: root)
        addMkfDew(on: root)
        addMkfGrass(on: root)
        addMkfButterfly(on: root)
        addMkfStone(on: root)
        addMkfSoil(on: root)
        addMkfCloth(on: root)
        addMkfBase(on: root)
        addMkfShadow(on: root)
        polishMonkeyflowerMaterials(on: root)
    }

    private static func addMkfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMkfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.monkeyflowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.14, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkfStems(on root: SCNNode) {
        if root.childNode(withName: "htMkfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.monkeyflowerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.07, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMkfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.monkeyflowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.17, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMkfBees(on root: SCNNode) {
        if root.childNode(withName: "htMkfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.monkeyflowerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.24, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkfDew(on root: SCNNode) {
        if root.childNode(withName: "htMkfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.monkeyflowerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.08, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMkfGrass(on root: SCNNode) {
        if root.childNode(withName: "htMkfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.monkeyflowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.16, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMkfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMkfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.monkeyflowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.3, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkfStone(on root: SCNNode) {
        if root.childNode(withName: "htMkfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.monkeyflowerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkfSoil(on root: SCNNode) {
        if root.childNode(withName: "htMkfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.monkeyflowerSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMkfCloth(on root: SCNNode) {
        if root.childNode(withName: "htMkfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.monkeyflowerCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMkfBase(on root: SCNNode) {
        if root.childNode(withName: "htMkfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.monkeyflowerBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMkfShadow(on root: SCNNode) {
        if root.childNode(withName: "htMkfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkfShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.monkeyflowerShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMonkeyflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
