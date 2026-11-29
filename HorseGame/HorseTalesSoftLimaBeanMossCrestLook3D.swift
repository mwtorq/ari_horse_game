import SceneKit
import UIKit

/// Soft HT SoftLimaBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimaBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABGBlooms(on: root)
        addABGStems(on: root)
        addABGLeaves(on: root)
        addABGBees(on: root)
        addABGDew(on: root)
        addABGGrass(on: root)
        addABGButterfly(on: root)
        addABGStone(on: root)
        addABGSoil(on: root)
        addABGCloth(on: root)
        addABGBase(on: root)
        addABGShadow(on: root)
        polishSoftLimaBeanMossCrestMaterials(on: root)
    }

    private static func addABGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimaBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABGStems(on root: SCNNode) {
        if root.childNode(withName: "htABGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimaBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimaBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABGBees(on root: SCNNode) {
        if root.childNode(withName: "htABGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimaBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABGDew(on root: SCNNode) {
        if root.childNode(withName: "htABGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimaBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABGGrass(on root: SCNNode) {
        if root.childNode(withName: "htABGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimaBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimaBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABGStone(on root: SCNNode) {
        if root.childNode(withName: "htABGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimaBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABGSoil(on root: SCNNode) {
        if root.childNode(withName: "htABGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimaBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABGCloth(on root: SCNNode) {
        if root.childNode(withName: "htABGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimaBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABGBase(on root: SCNNode) {
        if root.childNode(withName: "htABGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimaBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABGShadow(on root: SCNNode) {
        if root.childNode(withName: "htABGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimaBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimaBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
