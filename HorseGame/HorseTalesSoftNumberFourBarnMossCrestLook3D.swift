import SceneKit
import UIKit

/// Soft HT SoftNumberFourBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberFourBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINHBlooms(on: root)
        addINHStems(on: root)
        addINHLeaves(on: root)
        addINHBees(on: root)
        addINHDew(on: root)
        addINHGrass(on: root)
        addINHButterfly(on: root)
        addINHStone(on: root)
        addINHSoil(on: root)
        addINHCloth(on: root)
        addINHBase(on: root)
        addINHShadow(on: root)
        polishSoftNumberFourBarnMossCrestMaterials(on: root)
    }

    private static func addINHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberFourBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINHStems(on root: SCNNode) {
        if root.childNode(withName: "htINHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberFourBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberFourBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINHBees(on root: SCNNode) {
        if root.childNode(withName: "htINHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberFourBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINHDew(on root: SCNNode) {
        if root.childNode(withName: "htINHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberFourBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINHGrass(on root: SCNNode) {
        if root.childNode(withName: "htINHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberFourBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberFourBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINHStone(on root: SCNNode) {
        if root.childNode(withName: "htINHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberFourBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINHSoil(on root: SCNNode) {
        if root.childNode(withName: "htINHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberFourBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINHCloth(on root: SCNNode) {
        if root.childNode(withName: "htINHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberFourBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINHBase(on root: SCNNode) {
        if root.childNode(withName: "htINHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberFourBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINHShadow(on root: SCNNode) {
        if root.childNode(withName: "htINHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberFourBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberFourBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
