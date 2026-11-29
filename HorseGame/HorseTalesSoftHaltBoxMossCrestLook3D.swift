import SceneKit
import UIKit

/// Soft HT SoftHaltBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaltBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBACBlooms(on: root)
        addBACStems(on: root)
        addBACLeaves(on: root)
        addBACBees(on: root)
        addBACDew(on: root)
        addBACGrass(on: root)
        addBACButterfly(on: root)
        addBACStone(on: root)
        addBACSoil(on: root)
        addBACCloth(on: root)
        addBACBase(on: root)
        addBACShadow(on: root)
        polishSoftHaltBoxMossCrestMaterials(on: root)
    }

    private static func addBACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaltBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBACStems(on root: SCNNode) {
        if root.childNode(withName: "htBACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaltBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaltBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBACBees(on root: SCNNode) {
        if root.childNode(withName: "htBACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaltBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBACDew(on root: SCNNode) {
        if root.childNode(withName: "htBACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaltBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBACGrass(on root: SCNNode) {
        if root.childNode(withName: "htBACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaltBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaltBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBACStone(on root: SCNNode) {
        if root.childNode(withName: "htBACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaltBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBACSoil(on root: SCNNode) {
        if root.childNode(withName: "htBACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaltBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBACCloth(on root: SCNNode) {
        if root.childNode(withName: "htBACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaltBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBACBase(on root: SCNNode) {
        if root.childNode(withName: "htBACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaltBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBACShadow(on root: SCNNode) {
        if root.childNode(withName: "htBACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBACShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaltBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaltBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
