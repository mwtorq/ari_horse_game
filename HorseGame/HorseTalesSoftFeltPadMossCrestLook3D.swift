import SceneKit
import UIKit

/// Soft HT SoftFeltPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeltPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDHBlooms(on: root)
        addBDHStems(on: root)
        addBDHLeaves(on: root)
        addBDHBees(on: root)
        addBDHDew(on: root)
        addBDHGrass(on: root)
        addBDHButterfly(on: root)
        addBDHStone(on: root)
        addBDHSoil(on: root)
        addBDHCloth(on: root)
        addBDHBase(on: root)
        addBDHShadow(on: root)
        polishSoftFeltPadMossCrestMaterials(on: root)
    }

    private static func addBDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeltPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDHStems(on root: SCNNode) {
        if root.childNode(withName: "htBDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeltPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeltPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDHBees(on root: SCNNode) {
        if root.childNode(withName: "htBDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeltPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDHDew(on root: SCNNode) {
        if root.childNode(withName: "htBDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeltPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeltPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeltPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDHStone(on root: SCNNode) {
        if root.childNode(withName: "htBDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeltPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeltPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeltPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDHBase(on root: SCNNode) {
        if root.childNode(withName: "htBDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeltPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeltPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeltPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
