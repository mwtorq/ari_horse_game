import SceneKit
import UIKit

/// Soft HT SoftClickBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClickBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQbpBlooms(on: root)
        addQbpStems(on: root)
        addQbpLeaves(on: root)
        addQbpBees(on: root)
        addQbpDew(on: root)
        addQbpGrass(on: root)
        addQbpButterfly(on: root)
        addQbpStone(on: root)
        addQbpSoil(on: root)
        addQbpCloth(on: root)
        addQbpBase(on: root)
        addQbpShadow(on: root)
        polishSoftClickBeetleMossCrestMaterials(on: root)
    }

    private static func addQbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClickBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbpStems(on root: SCNNode) {
        if root.childNode(withName: "htQbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClickBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClickBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQbpBees(on root: SCNNode) {
        if root.childNode(withName: "htQbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClickBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbpDew(on root: SCNNode) {
        if root.childNode(withName: "htQbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClickBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htQbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClickBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClickBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbpStone(on root: SCNNode) {
        if root.childNode(withName: "htQbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClickBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htQbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClickBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htQbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClickBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbpBase(on root: SCNNode) {
        if root.childNode(withName: "htQbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClickBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htQbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClickBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClickBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
