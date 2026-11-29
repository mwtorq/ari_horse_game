import SceneKit
import UIKit

/// Soft HT SoftFreshMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreshMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmcBlooms(on: root)
        addFmcStems(on: root)
        addFmcLeaves(on: root)
        addFmcBees(on: root)
        addFmcDew(on: root)
        addFmcGrass(on: root)
        addFmcButterfly(on: root)
        addFmcStone(on: root)
        addFmcSoil(on: root)
        addFmcCloth(on: root)
        addFmcBase(on: root)
        addFmcShadow(on: root)
        polishSoftFreshMeadowCrestMaterials(on: root)
    }

    private static func addFmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreshMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmcStems(on root: SCNNode) {
        if root.childNode(withName: "htFmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreshMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreshMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmcBees(on root: SCNNode) {
        if root.childNode(withName: "htFmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreshMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmcDew(on root: SCNNode) {
        if root.childNode(withName: "htFmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreshMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreshMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreshMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmcStone(on root: SCNNode) {
        if root.childNode(withName: "htFmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreshMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFreshMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFreshMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmcBase(on root: SCNNode) {
        if root.childNode(withName: "htFmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFreshMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFreshMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreshMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
