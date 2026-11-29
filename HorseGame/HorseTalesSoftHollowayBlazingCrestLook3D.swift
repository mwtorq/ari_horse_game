import SceneKit
import UIKit

/// Soft HT SoftHollowayBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollowayBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHwyBlooms(on: root)
        addHwyStems(on: root)
        addHwyLeaves(on: root)
        addHwyBees(on: root)
        addHwyDew(on: root)
        addHwyGrass(on: root)
        addHwyButterfly(on: root)
        addHwyStone(on: root)
        addHwySoil(on: root)
        addHwyCloth(on: root)
        addHwyBase(on: root)
        addHwyShadow(on: root)
        polishSoftHollowayBlazingCrestMaterials(on: root)
    }

    private static func addHwyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHwyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollowayBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwyStems(on root: SCNNode) {
        if root.childNode(withName: "htHwyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollowayBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHwyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollowayBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHwyBees(on root: SCNNode) {
        if root.childNode(withName: "htHwyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollowayBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwyDew(on root: SCNNode) {
        if root.childNode(withName: "htHwyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollowayBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHwyGrass(on root: SCNNode) {
        if root.childNode(withName: "htHwyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollowayBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHwyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHwyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollowayBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwyStone(on root: SCNNode) {
        if root.childNode(withName: "htHwyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollowayBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwySoil(on root: SCNNode) {
        if root.childNode(withName: "htHwySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowayBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwyCloth(on root: SCNNode) {
        if root.childNode(withName: "htHwyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowayBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwyBase(on root: SCNNode) {
        if root.childNode(withName: "htHwyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowayBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwyShadow(on root: SCNNode) {
        if root.childNode(withName: "htHwyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowayBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollowayBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
