import SceneKit
import UIKit

/// Soft HT SoftCantleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCantleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYPBlooms(on: root)
        addAYPStems(on: root)
        addAYPLeaves(on: root)
        addAYPBees(on: root)
        addAYPDew(on: root)
        addAYPGrass(on: root)
        addAYPButterfly(on: root)
        addAYPStone(on: root)
        addAYPSoil(on: root)
        addAYPCloth(on: root)
        addAYPBase(on: root)
        addAYPShadow(on: root)
        polishSoftCantleBagMossCrestMaterials(on: root)
    }

    private static func addAYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCantleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYPStems(on root: SCNNode) {
        if root.childNode(withName: "htAYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCantleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCantleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYPBees(on root: SCNNode) {
        if root.childNode(withName: "htAYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCantleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYPDew(on root: SCNNode) {
        if root.childNode(withName: "htAYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCantleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCantleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCantleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYPStone(on root: SCNNode) {
        if root.childNode(withName: "htAYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCantleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCantleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCantleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYPBase(on root: SCNNode) {
        if root.childNode(withName: "htAYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCantleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCantleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCantleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
