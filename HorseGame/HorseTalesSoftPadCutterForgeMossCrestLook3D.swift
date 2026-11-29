import SceneKit
import UIKit

/// Soft HT SoftPadCutterForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadCutterForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZCBlooms(on: root)
        addEZCStems(on: root)
        addEZCLeaves(on: root)
        addEZCBees(on: root)
        addEZCDew(on: root)
        addEZCGrass(on: root)
        addEZCButterfly(on: root)
        addEZCStone(on: root)
        addEZCSoil(on: root)
        addEZCCloth(on: root)
        addEZCBase(on: root)
        addEZCShadow(on: root)
        polishSoftPadCutterForgeMossCrestMaterials(on: root)
    }

    private static func addEZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadCutterForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZCStems(on root: SCNNode) {
        if root.childNode(withName: "htEZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadCutterForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadCutterForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZCBees(on root: SCNNode) {
        if root.childNode(withName: "htEZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadCutterForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZCDew(on root: SCNNode) {
        if root.childNode(withName: "htEZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadCutterForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadCutterForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadCutterForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZCStone(on root: SCNNode) {
        if root.childNode(withName: "htEZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadCutterForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPadCutterForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPadCutterForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZCBase(on root: SCNNode) {
        if root.childNode(withName: "htEZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPadCutterForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPadCutterForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadCutterForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
