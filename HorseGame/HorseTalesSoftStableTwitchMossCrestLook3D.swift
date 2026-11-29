import SceneKit
import UIKit

/// Soft HT SoftStableTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNEBlooms(on: root)
        addCNEStems(on: root)
        addCNELeaves(on: root)
        addCNEBees(on: root)
        addCNEDew(on: root)
        addCNEGrass(on: root)
        addCNEButterfly(on: root)
        addCNEStone(on: root)
        addCNESoil(on: root)
        addCNECloth(on: root)
        addCNEBase(on: root)
        addCNEShadow(on: root)
        polishSoftStableTwitchMossCrestMaterials(on: root)
    }

    private static func addCNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNEStems(on root: SCNNode) {
        if root.childNode(withName: "htCNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNEBees(on root: SCNNode) {
        if root.childNode(withName: "htCNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNEDew(on root: SCNNode) {
        if root.childNode(withName: "htCNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNEStone(on root: SCNNode) {
        if root.childNode(withName: "htCNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNESoil(on root: SCNNode) {
        if root.childNode(withName: "htCNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNECloth(on root: SCNNode) {
        if root.childNode(withName: "htCNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNEBase(on root: SCNNode) {
        if root.childNode(withName: "htCNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
