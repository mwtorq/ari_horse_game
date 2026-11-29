import SceneKit
import UIKit

/// Soft HT SoftNumnahQuiltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumnahQuiltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUCBlooms(on: root)
        addBUCStems(on: root)
        addBUCLeaves(on: root)
        addBUCBees(on: root)
        addBUCDew(on: root)
        addBUCGrass(on: root)
        addBUCButterfly(on: root)
        addBUCStone(on: root)
        addBUCSoil(on: root)
        addBUCCloth(on: root)
        addBUCBase(on: root)
        addBUCShadow(on: root)
        polishSoftNumnahQuiltMossCrestMaterials(on: root)
    }

    private static func addBUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumnahQuiltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUCStems(on root: SCNNode) {
        if root.childNode(withName: "htBUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumnahQuiltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumnahQuiltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUCBees(on root: SCNNode) {
        if root.childNode(withName: "htBUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumnahQuiltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUCDew(on root: SCNNode) {
        if root.childNode(withName: "htBUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumnahQuiltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumnahQuiltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumnahQuiltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUCStone(on root: SCNNode) {
        if root.childNode(withName: "htBUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumnahQuiltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahQuiltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahQuiltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUCBase(on root: SCNNode) {
        if root.childNode(withName: "htBUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahQuiltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahQuiltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumnahQuiltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
