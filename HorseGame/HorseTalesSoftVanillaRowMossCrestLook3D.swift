import SceneKit
import UIKit

/// Soft HT SoftVanillaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVanillaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGEBlooms(on: root)
        addAGEStems(on: root)
        addAGELeaves(on: root)
        addAGEBees(on: root)
        addAGEDew(on: root)
        addAGEGrass(on: root)
        addAGEButterfly(on: root)
        addAGEStone(on: root)
        addAGESoil(on: root)
        addAGECloth(on: root)
        addAGEBase(on: root)
        addAGEShadow(on: root)
        polishSoftVanillaRowMossCrestMaterials(on: root)
    }

    private static func addAGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVanillaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGEStems(on root: SCNNode) {
        if root.childNode(withName: "htAGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVanillaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVanillaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGEBees(on root: SCNNode) {
        if root.childNode(withName: "htAGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVanillaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGEDew(on root: SCNNode) {
        if root.childNode(withName: "htAGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVanillaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVanillaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVanillaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGEStone(on root: SCNNode) {
        if root.childNode(withName: "htAGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVanillaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGESoil(on root: SCNNode) {
        if root.childNode(withName: "htAGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVanillaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGECloth(on root: SCNNode) {
        if root.childNode(withName: "htAGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVanillaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGEBase(on root: SCNNode) {
        if root.childNode(withName: "htAGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVanillaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVanillaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVanillaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
