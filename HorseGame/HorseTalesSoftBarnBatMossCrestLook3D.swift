import SceneKit
import UIKit

/// Soft HT SoftBarnBatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGHBlooms(on: root)
        addBGHStems(on: root)
        addBGHLeaves(on: root)
        addBGHBees(on: root)
        addBGHDew(on: root)
        addBGHGrass(on: root)
        addBGHButterfly(on: root)
        addBGHStone(on: root)
        addBGHSoil(on: root)
        addBGHCloth(on: root)
        addBGHBase(on: root)
        addBGHShadow(on: root)
        polishSoftBarnBatMossCrestMaterials(on: root)
    }

    private static func addBGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGHStems(on root: SCNNode) {
        if root.childNode(withName: "htBGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGHBees(on root: SCNNode) {
        if root.childNode(withName: "htBGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGHDew(on root: SCNNode) {
        if root.childNode(withName: "htBGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGHStone(on root: SCNNode) {
        if root.childNode(withName: "htBGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGHBase(on root: SCNNode) {
        if root.childNode(withName: "htBGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnBatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
