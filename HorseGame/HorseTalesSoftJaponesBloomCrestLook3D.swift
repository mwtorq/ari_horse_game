import SceneKit
import UIKit

/// Soft HT SoftJaponesBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJaponesBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUyyBlooms(on: root)
        addUyyStems(on: root)
        addUyyLeaves(on: root)
        addUyyBees(on: root)
        addUyyDew(on: root)
        addUyyGrass(on: root)
        addUyyButterfly(on: root)
        addUyyStone(on: root)
        addUyySoil(on: root)
        addUyyCloth(on: root)
        addUyyBase(on: root)
        addUyyShadow(on: root)
        polishSoftJaponesBloomCrestMaterials(on: root)
    }

    private static func addUyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJaponesBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyyStems(on root: SCNNode) {
        if root.childNode(withName: "htUyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJaponesBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJaponesBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUyyBees(on root: SCNNode) {
        if root.childNode(withName: "htUyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJaponesBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyyDew(on root: SCNNode) {
        if root.childNode(withName: "htUyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJaponesBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htUyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJaponesBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJaponesBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyyStone(on root: SCNNode) {
        if root.childNode(withName: "htUyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJaponesBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyySoil(on root: SCNNode) {
        if root.childNode(withName: "htUyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJaponesBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htUyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJaponesBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyyBase(on root: SCNNode) {
        if root.childNode(withName: "htUyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJaponesBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htUyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJaponesBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJaponesBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
