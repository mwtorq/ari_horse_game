import SceneKit
import UIKit

/// Soft HT SoftSolariumBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolariumBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIHBlooms(on: root)
        addGIHStems(on: root)
        addGIHLeaves(on: root)
        addGIHBees(on: root)
        addGIHDew(on: root)
        addGIHGrass(on: root)
        addGIHButterfly(on: root)
        addGIHStone(on: root)
        addGIHSoil(on: root)
        addGIHCloth(on: root)
        addGIHBase(on: root)
        addGIHShadow(on: root)
        polishSoftSolariumBarnMossCrestMaterials(on: root)
    }

    private static func addGIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolariumBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIHStems(on root: SCNNode) {
        if root.childNode(withName: "htGIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolariumBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolariumBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIHBees(on root: SCNNode) {
        if root.childNode(withName: "htGIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolariumBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIHDew(on root: SCNNode) {
        if root.childNode(withName: "htGIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolariumBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolariumBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolariumBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIHStone(on root: SCNNode) {
        if root.childNode(withName: "htGIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolariumBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolariumBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolariumBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIHBase(on root: SCNNode) {
        if root.childNode(withName: "htGIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolariumBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolariumBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolariumBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
