import SceneKit
import UIKit

/// Soft HT SoftVultureRoostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVultureRoostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKCBlooms(on: root)
        addBKCStems(on: root)
        addBKCLeaves(on: root)
        addBKCBees(on: root)
        addBKCDew(on: root)
        addBKCGrass(on: root)
        addBKCButterfly(on: root)
        addBKCStone(on: root)
        addBKCSoil(on: root)
        addBKCCloth(on: root)
        addBKCBase(on: root)
        addBKCShadow(on: root)
        polishSoftVultureRoostMossCrestMaterials(on: root)
    }

    private static func addBKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVultureRoostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKCStems(on root: SCNNode) {
        if root.childNode(withName: "htBKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVultureRoostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVultureRoostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKCBees(on root: SCNNode) {
        if root.childNode(withName: "htBKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVultureRoostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKCDew(on root: SCNNode) {
        if root.childNode(withName: "htBKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVultureRoostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVultureRoostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVultureRoostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKCStone(on root: SCNNode) {
        if root.childNode(withName: "htBKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVultureRoostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVultureRoostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVultureRoostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKCBase(on root: SCNNode) {
        if root.childNode(withName: "htBKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVultureRoostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVultureRoostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVultureRoostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
