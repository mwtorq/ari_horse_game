import SceneKit
import UIKit

/// Soft HT SoftRollerPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWWBlooms(on: root)
        addBWWStems(on: root)
        addBWWLeaves(on: root)
        addBWWBees(on: root)
        addBWWDew(on: root)
        addBWWGrass(on: root)
        addBWWButterfly(on: root)
        addBWWStone(on: root)
        addBWWSoil(on: root)
        addBWWCloth(on: root)
        addBWWBase(on: root)
        addBWWShadow(on: root)
        polishSoftRollerPadMossCrestMaterials(on: root)
    }

    private static func addBWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWWStems(on root: SCNNode) {
        if root.childNode(withName: "htBWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWWBees(on root: SCNNode) {
        if root.childNode(withName: "htBWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWWDew(on root: SCNNode) {
        if root.childNode(withName: "htBWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWWStone(on root: SCNNode) {
        if root.childNode(withName: "htBWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWWBase(on root: SCNNode) {
        if root.childNode(withName: "htBWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
