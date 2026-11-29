import SceneKit
import UIKit

/// Soft HT SoftRailPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRailPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNUBlooms(on: root)
        addBNUStems(on: root)
        addBNULeaves(on: root)
        addBNUBees(on: root)
        addBNUDew(on: root)
        addBNUGrass(on: root)
        addBNUButterfly(on: root)
        addBNUStone(on: root)
        addBNUSoil(on: root)
        addBNUCloth(on: root)
        addBNUBase(on: root)
        addBNUShadow(on: root)
        polishSoftRailPenMossCrestMaterials(on: root)
    }

    private static func addBNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRailPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNUStems(on root: SCNNode) {
        if root.childNode(withName: "htBNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRailPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRailPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNUBees(on root: SCNNode) {
        if root.childNode(withName: "htBNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRailPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNUDew(on root: SCNNode) {
        if root.childNode(withName: "htBNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRailPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRailPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRailPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNUStone(on root: SCNNode) {
        if root.childNode(withName: "htBNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRailPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRailPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRailPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNUBase(on root: SCNNode) {
        if root.childNode(withName: "htBNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRailPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRailPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRailPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
