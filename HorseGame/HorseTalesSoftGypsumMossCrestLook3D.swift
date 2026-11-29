import SceneKit
import UIKit

/// Soft HT SoftGypsumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGypsumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRguBlooms(on: root)
        addRguStems(on: root)
        addRguLeaves(on: root)
        addRguBees(on: root)
        addRguDew(on: root)
        addRguGrass(on: root)
        addRguButterfly(on: root)
        addRguStone(on: root)
        addRguSoil(on: root)
        addRguCloth(on: root)
        addRguBase(on: root)
        addRguShadow(on: root)
        polishSoftGypsumMossCrestMaterials(on: root)
    }

    private static func addRguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGypsumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRguStems(on root: SCNNode) {
        if root.childNode(withName: "htRguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGypsumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGypsumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRguBees(on root: SCNNode) {
        if root.childNode(withName: "htRguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGypsumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRguDew(on root: SCNNode) {
        if root.childNode(withName: "htRguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGypsumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRguGrass(on root: SCNNode) {
        if root.childNode(withName: "htRguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGypsumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGypsumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRguStone(on root: SCNNode) {
        if root.childNode(withName: "htRguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGypsumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRguSoil(on root: SCNNode) {
        if root.childNode(withName: "htRguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGypsumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRguCloth(on root: SCNNode) {
        if root.childNode(withName: "htRguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGypsumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRguBase(on root: SCNNode) {
        if root.childNode(withName: "htRguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGypsumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRguShadow(on root: SCNNode) {
        if root.childNode(withName: "htRguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRguShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGypsumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGypsumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
