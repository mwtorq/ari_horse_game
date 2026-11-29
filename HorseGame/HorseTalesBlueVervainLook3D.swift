import SceneKit
import UIKit

/// Soft HT BlueVervain accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlueVervainLook3D {

    static func applyAll(on root: SCNNode) {
        addBvvBlooms(on: root)
        addBvvStems(on: root)
        addBvvLeaves(on: root)
        addBvvBees(on: root)
        addBvvDew(on: root)
        addBvvGrass(on: root)
        addBvvButterfly(on: root)
        addBvvStone(on: root)
        addBvvSoil(on: root)
        addBvvCloth(on: root)
        addBvvBase(on: root)
        addBvvShadow(on: root)
        polishBlueVervainMaterials(on: root)
    }

    private static func addBvvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBvvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.blueVervainBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.28, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvvStems(on root: SCNNode) {
        if root.childNode(withName: "htBvvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.blueVervainStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.14, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBvvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBvvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.blueVervainLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.31, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBvvBees(on root: SCNNode) {
        if root.childNode(withName: "htBvvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.blueVervainBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.38, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvvDew(on root: SCNNode) {
        if root.childNode(withName: "htBvvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.blueVervainDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.15, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBvvGrass(on root: SCNNode) {
        if root.childNode(withName: "htBvvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.blueVervainGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.3, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBvvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBvvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.blueVervainButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.44, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvvStone(on root: SCNNode) {
        if root.childNode(withName: "htBvvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.blueVervainStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBvvSoil(on root: SCNNode) {
        if root.childNode(withName: "htBvvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.blueVervainSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBvvCloth(on root: SCNNode) {
        if root.childNode(withName: "htBvvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.blueVervainCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBvvBase(on root: SCNNode) {
        if root.childNode(withName: "htBvvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.blueVervainBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBvvShadow(on root: SCNNode) {
        if root.childNode(withName: "htBvvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvvShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.blueVervainShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBlueVervainMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
