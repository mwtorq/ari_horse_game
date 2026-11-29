import SceneKit
import UIKit

/// Soft HT SoftWallJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWallJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYWBlooms(on: root)
        addAYWStems(on: root)
        addAYWLeaves(on: root)
        addAYWBees(on: root)
        addAYWDew(on: root)
        addAYWGrass(on: root)
        addAYWButterfly(on: root)
        addAYWStone(on: root)
        addAYWSoil(on: root)
        addAYWCloth(on: root)
        addAYWBase(on: root)
        addAYWShadow(on: root)
        polishSoftWallJumpMossCrestMaterials(on: root)
    }

    private static func addAYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWallJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYWStems(on root: SCNNode) {
        if root.childNode(withName: "htAYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWallJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWallJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYWBees(on root: SCNNode) {
        if root.childNode(withName: "htAYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWallJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYWDew(on root: SCNNode) {
        if root.childNode(withName: "htAYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWallJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWallJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWallJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYWStone(on root: SCNNode) {
        if root.childNode(withName: "htAYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWallJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWallJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWallJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYWBase(on root: SCNNode) {
        if root.childNode(withName: "htAYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWallJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWallJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWallJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
