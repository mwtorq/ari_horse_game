import SceneKit
import UIKit

/// Soft HT SoftNeemCakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeemCakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRCBlooms(on: root)
        addDRCStems(on: root)
        addDRCLeaves(on: root)
        addDRCBees(on: root)
        addDRCDew(on: root)
        addDRCGrass(on: root)
        addDRCButterfly(on: root)
        addDRCStone(on: root)
        addDRCSoil(on: root)
        addDRCCloth(on: root)
        addDRCBase(on: root)
        addDRCShadow(on: root)
        polishSoftNeemCakeMossCrestMaterials(on: root)
    }

    private static func addDRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeemCakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRCStems(on root: SCNNode) {
        if root.childNode(withName: "htDRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeemCakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeemCakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRCBees(on root: SCNNode) {
        if root.childNode(withName: "htDRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeemCakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRCDew(on root: SCNNode) {
        if root.childNode(withName: "htDRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeemCakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeemCakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeemCakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRCStone(on root: SCNNode) {
        if root.childNode(withName: "htDRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeemCakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeemCakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeemCakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRCBase(on root: SCNNode) {
        if root.childNode(withName: "htDRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeemCakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeemCakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeemCakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
