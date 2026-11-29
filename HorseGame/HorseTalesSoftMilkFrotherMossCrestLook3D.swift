import SceneKit
import UIKit

/// Soft HT SoftMilkFrotherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkFrotherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWHBlooms(on: root)
        addDWHStems(on: root)
        addDWHLeaves(on: root)
        addDWHBees(on: root)
        addDWHDew(on: root)
        addDWHGrass(on: root)
        addDWHButterfly(on: root)
        addDWHStone(on: root)
        addDWHSoil(on: root)
        addDWHCloth(on: root)
        addDWHBase(on: root)
        addDWHShadow(on: root)
        polishSoftMilkFrotherMossCrestMaterials(on: root)
    }

    private static func addDWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkFrotherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWHStems(on root: SCNNode) {
        if root.childNode(withName: "htDWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkFrotherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkFrotherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWHBees(on root: SCNNode) {
        if root.childNode(withName: "htDWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkFrotherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWHDew(on root: SCNNode) {
        if root.childNode(withName: "htDWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkFrotherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkFrotherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkFrotherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWHStone(on root: SCNNode) {
        if root.childNode(withName: "htDWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkFrotherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkFrotherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkFrotherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWHBase(on root: SCNNode) {
        if root.childNode(withName: "htDWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkFrotherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkFrotherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkFrotherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
