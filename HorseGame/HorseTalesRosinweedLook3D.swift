import SceneKit
import UIKit

/// Soft HT Rosinweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRosinweedLook3D {

    static func applyAll(on root: SCNNode) {
        addRswBlooms(on: root)
        addRswStems(on: root)
        addRswLeaves(on: root)
        addRswBees(on: root)
        addRswDew(on: root)
        addRswGrass(on: root)
        addRswButterfly(on: root)
        addRswStone(on: root)
        addRswSoil(on: root)
        addRswCloth(on: root)
        addRswBase(on: root)
        addRswShadow(on: root)
        polishRosinweedMaterials(on: root)
    }

    private static func addRswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.rosinweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.26, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRswStems(on root: SCNNode) {
        if root.childNode(withName: "htRswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.rosinweedStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.13, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.rosinweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.29, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRswBees(on root: SCNNode) {
        if root.childNode(withName: "htRswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.rosinweedBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.36, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRswDew(on root: SCNNode) {
        if root.childNode(withName: "htRswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.rosinweedDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.14, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRswGrass(on root: SCNNode) {
        if root.childNode(withName: "htRswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.rosinweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.28, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.rosinweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.42, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRswStone(on root: SCNNode) {
        if root.childNode(withName: "htRswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.rosinweedStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRswSoil(on root: SCNNode) {
        if root.childNode(withName: "htRswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.rosinweedSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addRswCloth(on root: SCNNode) {
        if root.childNode(withName: "htRswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.rosinweedCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRswBase(on root: SCNNode) {
        if root.childNode(withName: "htRswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.rosinweedBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRswShadow(on root: SCNNode) {
        if root.childNode(withName: "htRswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRswShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.rosinweedShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRosinweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
