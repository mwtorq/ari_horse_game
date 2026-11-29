import SceneKit
import UIKit

/// Soft HT SoftVoleRunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVoleRunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBfpBlooms(on: root)
        addBfpStems(on: root)
        addBfpLeaves(on: root)
        addBfpBees(on: root)
        addBfpDew(on: root)
        addBfpGrass(on: root)
        addBfpButterfly(on: root)
        addBfpStone(on: root)
        addBfpSoil(on: root)
        addBfpCloth(on: root)
        addBfpBase(on: root)
        addBfpShadow(on: root)
        polishSoftVoleRunMossCrestMaterials(on: root)
    }

    private static func addBfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVoleRunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfpStems(on root: SCNNode) {
        if root.childNode(withName: "htBfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVoleRunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVoleRunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBfpBees(on root: SCNNode) {
        if root.childNode(withName: "htBfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVoleRunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfpDew(on root: SCNNode) {
        if root.childNode(withName: "htBfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVoleRunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htBfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVoleRunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVoleRunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfpStone(on root: SCNNode) {
        if root.childNode(withName: "htBfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVoleRunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htBfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVoleRunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htBfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVoleRunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfpBase(on root: SCNNode) {
        if root.childNode(withName: "htBfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVoleRunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htBfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVoleRunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVoleRunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
