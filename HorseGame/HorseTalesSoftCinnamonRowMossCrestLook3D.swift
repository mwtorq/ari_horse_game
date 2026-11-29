import SceneKit
import UIKit

/// Soft HT SoftCinnamonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinnamonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGMBlooms(on: root)
        addAGMStems(on: root)
        addAGMLeaves(on: root)
        addAGMBees(on: root)
        addAGMDew(on: root)
        addAGMGrass(on: root)
        addAGMButterfly(on: root)
        addAGMStone(on: root)
        addAGMSoil(on: root)
        addAGMCloth(on: root)
        addAGMBase(on: root)
        addAGMShadow(on: root)
        polishSoftCinnamonRowMossCrestMaterials(on: root)
    }

    private static func addAGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinnamonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGMStems(on root: SCNNode) {
        if root.childNode(withName: "htAGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinnamonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinnamonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGMBees(on root: SCNNode) {
        if root.childNode(withName: "htAGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinnamonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGMDew(on root: SCNNode) {
        if root.childNode(withName: "htAGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinnamonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinnamonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinnamonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGMStone(on root: SCNNode) {
        if root.childNode(withName: "htAGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinnamonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCinnamonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCinnamonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGMBase(on root: SCNNode) {
        if root.childNode(withName: "htAGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCinnamonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCinnamonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinnamonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
