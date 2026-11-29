import SceneKit
import UIKit

/// Soft HT SoftSaddleStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYHBlooms(on: root)
        addAYHStems(on: root)
        addAYHLeaves(on: root)
        addAYHBees(on: root)
        addAYHDew(on: root)
        addAYHGrass(on: root)
        addAYHButterfly(on: root)
        addAYHStone(on: root)
        addAYHSoil(on: root)
        addAYHCloth(on: root)
        addAYHBase(on: root)
        addAYHShadow(on: root)
        polishSoftSaddleStandMossCrestMaterials(on: root)
    }

    private static func addAYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYHStems(on root: SCNNode) {
        if root.childNode(withName: "htAYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYHBees(on root: SCNNode) {
        if root.childNode(withName: "htAYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYHDew(on root: SCNNode) {
        if root.childNode(withName: "htAYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYHStone(on root: SCNNode) {
        if root.childNode(withName: "htAYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYHBase(on root: SCNNode) {
        if root.childNode(withName: "htAYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
