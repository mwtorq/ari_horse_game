import SceneKit
import UIKit

/// Soft HT SoftGoldenrodLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addGrlBlooms(on: root)
        addGrlStems(on: root)
        addGrlLeaves(on: root)
        addGrlBees(on: root)
        addGrlDew(on: root)
        addGrlGrass(on: root)
        addGrlButterfly(on: root)
        addGrlStone(on: root)
        addGrlSoil(on: root)
        addGrlCloth(on: root)
        addGrlBase(on: root)
        addGrlShadow(on: root)
        polishSoftGoldenrodLeafMaterials(on: root)
    }

    private static func addGrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrlStems(on root: SCNNode) {
        if root.childNode(withName: "htGrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrlBees(on root: SCNNode) {
        if root.childNode(withName: "htGrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrlDew(on root: SCNNode) {
        if root.childNode(withName: "htGrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrlStone(on root: SCNNode) {
        if root.childNode(withName: "htGrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrlBase(on root: SCNNode) {
        if root.childNode(withName: "htGrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
