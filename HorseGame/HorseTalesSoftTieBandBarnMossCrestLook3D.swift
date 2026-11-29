import SceneKit
import UIKit

/// Soft HT SoftTieBandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieBandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILHBlooms(on: root)
        addILHStems(on: root)
        addILHLeaves(on: root)
        addILHBees(on: root)
        addILHDew(on: root)
        addILHGrass(on: root)
        addILHButterfly(on: root)
        addILHStone(on: root)
        addILHSoil(on: root)
        addILHCloth(on: root)
        addILHBase(on: root)
        addILHShadow(on: root)
        polishSoftTieBandBarnMossCrestMaterials(on: root)
    }

    private static func addILHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieBandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILHStems(on root: SCNNode) {
        if root.childNode(withName: "htILHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieBandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieBandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILHBees(on root: SCNNode) {
        if root.childNode(withName: "htILHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieBandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILHDew(on root: SCNNode) {
        if root.childNode(withName: "htILHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieBandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILHGrass(on root: SCNNode) {
        if root.childNode(withName: "htILHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieBandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieBandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILHStone(on root: SCNNode) {
        if root.childNode(withName: "htILHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieBandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILHSoil(on root: SCNNode) {
        if root.childNode(withName: "htILHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieBandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILHCloth(on root: SCNNode) {
        if root.childNode(withName: "htILHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieBandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILHBase(on root: SCNNode) {
        if root.childNode(withName: "htILHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieBandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILHShadow(on root: SCNNode) {
        if root.childNode(withName: "htILHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieBandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieBandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
