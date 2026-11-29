import SceneKit
import UIKit

/// Soft HT SoftIbisNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIbisNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLHBlooms(on: root)
        addBLHStems(on: root)
        addBLHLeaves(on: root)
        addBLHBees(on: root)
        addBLHDew(on: root)
        addBLHGrass(on: root)
        addBLHButterfly(on: root)
        addBLHStone(on: root)
        addBLHSoil(on: root)
        addBLHCloth(on: root)
        addBLHBase(on: root)
        addBLHShadow(on: root)
        polishSoftIbisNestMossCrestMaterials(on: root)
    }

    private static func addBLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIbisNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLHStems(on root: SCNNode) {
        if root.childNode(withName: "htBLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIbisNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIbisNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLHBees(on root: SCNNode) {
        if root.childNode(withName: "htBLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIbisNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLHDew(on root: SCNNode) {
        if root.childNode(withName: "htBLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIbisNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIbisNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIbisNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLHStone(on root: SCNNode) {
        if root.childNode(withName: "htBLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIbisNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIbisNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIbisNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLHBase(on root: SCNNode) {
        if root.childNode(withName: "htBLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIbisNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIbisNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIbisNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
