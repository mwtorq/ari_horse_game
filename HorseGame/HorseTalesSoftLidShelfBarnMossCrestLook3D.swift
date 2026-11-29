import SceneKit
import UIKit

/// Soft HT SoftLidShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAHBlooms(on: root)
        addKAHStems(on: root)
        addKAHLeaves(on: root)
        addKAHBees(on: root)
        addKAHDew(on: root)
        addKAHGrass(on: root)
        addKAHButterfly(on: root)
        addKAHStone(on: root)
        addKAHSoil(on: root)
        addKAHCloth(on: root)
        addKAHBase(on: root)
        addKAHShadow(on: root)
        polishSoftLidShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAHStems(on root: SCNNode) {
        if root.childNode(withName: "htKAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAHBees(on root: SCNNode) {
        if root.childNode(withName: "htKAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAHDew(on root: SCNNode) {
        if root.childNode(withName: "htKAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAHStone(on root: SCNNode) {
        if root.childNode(withName: "htKAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAHBase(on root: SCNNode) {
        if root.childNode(withName: "htKAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
