import SceneKit
import UIKit

/// Soft HT SoftCockeyeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCockeyeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYDBlooms(on: root)
        addBYDStems(on: root)
        addBYDLeaves(on: root)
        addBYDBees(on: root)
        addBYDDew(on: root)
        addBYDGrass(on: root)
        addBYDButterfly(on: root)
        addBYDStone(on: root)
        addBYDSoil(on: root)
        addBYDCloth(on: root)
        addBYDBase(on: root)
        addBYDShadow(on: root)
        polishSoftCockeyeMossCrestMaterials(on: root)
    }

    private static func addBYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCockeyeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYDStems(on root: SCNNode) {
        if root.childNode(withName: "htBYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCockeyeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCockeyeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYDBees(on root: SCNNode) {
        if root.childNode(withName: "htBYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCockeyeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYDDew(on root: SCNNode) {
        if root.childNode(withName: "htBYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCockeyeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCockeyeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCockeyeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYDStone(on root: SCNNode) {
        if root.childNode(withName: "htBYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCockeyeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCockeyeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCockeyeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYDBase(on root: SCNNode) {
        if root.childNode(withName: "htBYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCockeyeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCockeyeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCockeyeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
