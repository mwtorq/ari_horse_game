import SceneKit
import UIKit

/// Soft HT SoftTipplerPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTipplerPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPHBlooms(on: root)
        addBPHStems(on: root)
        addBPHLeaves(on: root)
        addBPHBees(on: root)
        addBPHDew(on: root)
        addBPHGrass(on: root)
        addBPHButterfly(on: root)
        addBPHStone(on: root)
        addBPHSoil(on: root)
        addBPHCloth(on: root)
        addBPHBase(on: root)
        addBPHShadow(on: root)
        polishSoftTipplerPigeonMossCrestMaterials(on: root)
    }

    private static func addBPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTipplerPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPHStems(on root: SCNNode) {
        if root.childNode(withName: "htBPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTipplerPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTipplerPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPHBees(on root: SCNNode) {
        if root.childNode(withName: "htBPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTipplerPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPHDew(on root: SCNNode) {
        if root.childNode(withName: "htBPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTipplerPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTipplerPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTipplerPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPHStone(on root: SCNNode) {
        if root.childNode(withName: "htBPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTipplerPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTipplerPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTipplerPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPHBase(on root: SCNNode) {
        if root.childNode(withName: "htBPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTipplerPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTipplerPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTipplerPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
