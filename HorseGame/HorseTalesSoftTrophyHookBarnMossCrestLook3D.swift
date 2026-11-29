import SceneKit
import UIKit

/// Soft HT SoftTrophyHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOZBlooms(on: root)
        addIOZStems(on: root)
        addIOZLeaves(on: root)
        addIOZBees(on: root)
        addIOZDew(on: root)
        addIOZGrass(on: root)
        addIOZButterfly(on: root)
        addIOZStone(on: root)
        addIOZSoil(on: root)
        addIOZCloth(on: root)
        addIOZBase(on: root)
        addIOZShadow(on: root)
        polishSoftTrophyHookBarnMossCrestMaterials(on: root)
    }

    private static func addIOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOZStems(on root: SCNNode) {
        if root.childNode(withName: "htIOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOZBees(on root: SCNNode) {
        if root.childNode(withName: "htIOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOZDew(on root: SCNNode) {
        if root.childNode(withName: "htIOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOZStone(on root: SCNNode) {
        if root.childNode(withName: "htIOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOZBase(on root: SCNNode) {
        if root.childNode(withName: "htIOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
