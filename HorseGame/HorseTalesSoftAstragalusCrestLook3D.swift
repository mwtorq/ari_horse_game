import SceneKit
import UIKit

/// Soft HT SoftAstragalusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAstragalusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsuBlooms(on: root)
        addAsuStems(on: root)
        addAsuLeaves(on: root)
        addAsuBees(on: root)
        addAsuDew(on: root)
        addAsuGrass(on: root)
        addAsuButterfly(on: root)
        addAsuStone(on: root)
        addAsuSoil(on: root)
        addAsuCloth(on: root)
        addAsuBase(on: root)
        addAsuShadow(on: root)
        polishSoftAstragalusCrestMaterials(on: root)
    }

    private static func addAsuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAstragalusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsuStems(on root: SCNNode) {
        if root.childNode(withName: "htAsuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAstragalusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAstragalusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsuBees(on root: SCNNode) {
        if root.childNode(withName: "htAsuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAstragalusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsuDew(on root: SCNNode) {
        if root.childNode(withName: "htAsuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAstragalusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsuGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAstragalusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAstragalusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsuStone(on root: SCNNode) {
        if root.childNode(withName: "htAsuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAstragalusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsuSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAstragalusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsuCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAstragalusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsuBase(on root: SCNNode) {
        if root.childNode(withName: "htAsuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAstragalusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsuShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAstragalusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAstragalusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
