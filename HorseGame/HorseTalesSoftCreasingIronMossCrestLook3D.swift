import SceneKit
import UIKit

/// Soft HT SoftCreasingIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreasingIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEWBlooms(on: root)
        addCEWStems(on: root)
        addCEWLeaves(on: root)
        addCEWBees(on: root)
        addCEWDew(on: root)
        addCEWGrass(on: root)
        addCEWButterfly(on: root)
        addCEWStone(on: root)
        addCEWSoil(on: root)
        addCEWCloth(on: root)
        addCEWBase(on: root)
        addCEWShadow(on: root)
        polishSoftCreasingIronMossCrestMaterials(on: root)
    }

    private static func addCEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreasingIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEWStems(on root: SCNNode) {
        if root.childNode(withName: "htCEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreasingIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreasingIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEWBees(on root: SCNNode) {
        if root.childNode(withName: "htCEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreasingIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEWDew(on root: SCNNode) {
        if root.childNode(withName: "htCEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreasingIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreasingIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreasingIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEWStone(on root: SCNNode) {
        if root.childNode(withName: "htCEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreasingIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreasingIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreasingIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEWBase(on root: SCNNode) {
        if root.childNode(withName: "htCEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreasingIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreasingIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreasingIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
