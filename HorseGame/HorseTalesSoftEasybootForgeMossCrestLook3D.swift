import SceneKit
import UIKit

/// Soft HT SoftEasybootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasybootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZXBlooms(on: root)
        addEZXStems(on: root)
        addEZXLeaves(on: root)
        addEZXBees(on: root)
        addEZXDew(on: root)
        addEZXGrass(on: root)
        addEZXButterfly(on: root)
        addEZXStone(on: root)
        addEZXSoil(on: root)
        addEZXCloth(on: root)
        addEZXBase(on: root)
        addEZXShadow(on: root)
        polishSoftEasybootForgeMossCrestMaterials(on: root)
    }

    private static func addEZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasybootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZXStems(on root: SCNNode) {
        if root.childNode(withName: "htEZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasybootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasybootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZXBees(on root: SCNNode) {
        if root.childNode(withName: "htEZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasybootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZXDew(on root: SCNNode) {
        if root.childNode(withName: "htEZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasybootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasybootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasybootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZXStone(on root: SCNNode) {
        if root.childNode(withName: "htEZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasybootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEasybootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEasybootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZXBase(on root: SCNNode) {
        if root.childNode(withName: "htEZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEasybootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEasybootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasybootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
