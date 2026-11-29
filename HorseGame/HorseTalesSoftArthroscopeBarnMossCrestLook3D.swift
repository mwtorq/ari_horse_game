import SceneKit
import UIKit

/// Soft HT SoftArthroscopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArthroscopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHBBlooms(on: root)
        addGHBStems(on: root)
        addGHBLeaves(on: root)
        addGHBBees(on: root)
        addGHBDew(on: root)
        addGHBGrass(on: root)
        addGHBButterfly(on: root)
        addGHBStone(on: root)
        addGHBSoil(on: root)
        addGHBCloth(on: root)
        addGHBBase(on: root)
        addGHBShadow(on: root)
        polishSoftArthroscopeBarnMossCrestMaterials(on: root)
    }

    private static func addGHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softArthroscopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHBStems(on root: SCNNode) {
        if root.childNode(withName: "htGHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softArthroscopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softArthroscopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHBBees(on root: SCNNode) {
        if root.childNode(withName: "htGHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softArthroscopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHBDew(on root: SCNNode) {
        if root.childNode(withName: "htGHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softArthroscopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softArthroscopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softArthroscopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHBStone(on root: SCNNode) {
        if root.childNode(withName: "htGHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softArthroscopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArthroscopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArthroscopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHBBase(on root: SCNNode) {
        if root.childNode(withName: "htGHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArthroscopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArthroscopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArthroscopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
