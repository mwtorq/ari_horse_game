import SceneKit
import UIKit

/// Soft HT SoftRiceBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiceBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACUBlooms(on: root)
        addACUStems(on: root)
        addACULeaves(on: root)
        addACUBees(on: root)
        addACUDew(on: root)
        addACUGrass(on: root)
        addACUButterfly(on: root)
        addACUStone(on: root)
        addACUSoil(on: root)
        addACUCloth(on: root)
        addACUBase(on: root)
        addACUShadow(on: root)
        polishSoftRiceBeanMossCrestMaterials(on: root)
    }

    private static func addACUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiceBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACUStems(on root: SCNNode) {
        if root.childNode(withName: "htACUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiceBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACULeaves(on root: SCNNode) {
        if root.childNode(withName: "htACULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiceBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACUBees(on root: SCNNode) {
        if root.childNode(withName: "htACUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiceBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACUDew(on root: SCNNode) {
        if root.childNode(withName: "htACUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiceBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACUGrass(on root: SCNNode) {
        if root.childNode(withName: "htACUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiceBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiceBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACUStone(on root: SCNNode) {
        if root.childNode(withName: "htACUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiceBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACUSoil(on root: SCNNode) {
        if root.childNode(withName: "htACUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiceBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACUCloth(on root: SCNNode) {
        if root.childNode(withName: "htACUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiceBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACUBase(on root: SCNNode) {
        if root.childNode(withName: "htACUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiceBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACUShadow(on root: SCNNode) {
        if root.childNode(withName: "htACUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiceBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiceBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
