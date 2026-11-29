import SceneKit
import UIKit

/// Soft HT SoftTinamouPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinamouPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOBBlooms(on: root)
        addBOBStems(on: root)
        addBOBLeaves(on: root)
        addBOBBees(on: root)
        addBOBDew(on: root)
        addBOBGrass(on: root)
        addBOBButterfly(on: root)
        addBOBStone(on: root)
        addBOBSoil(on: root)
        addBOBCloth(on: root)
        addBOBBase(on: root)
        addBOBShadow(on: root)
        polishSoftTinamouPenMossCrestMaterials(on: root)
    }

    private static func addBOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinamouPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOBStems(on root: SCNNode) {
        if root.childNode(withName: "htBOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinamouPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinamouPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOBBees(on root: SCNNode) {
        if root.childNode(withName: "htBOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinamouPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOBDew(on root: SCNNode) {
        if root.childNode(withName: "htBOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinamouPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinamouPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinamouPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOBStone(on root: SCNNode) {
        if root.childNode(withName: "htBOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinamouPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinamouPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinamouPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOBBase(on root: SCNNode) {
        if root.childNode(withName: "htBOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinamouPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinamouPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinamouPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
