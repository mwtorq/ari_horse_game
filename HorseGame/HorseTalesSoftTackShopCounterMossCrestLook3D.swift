import SceneKit
import UIKit

/// Soft HT SoftTackShopCounterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopCounterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAJBlooms(on: root)
        addHAJStems(on: root)
        addHAJLeaves(on: root)
        addHAJBees(on: root)
        addHAJDew(on: root)
        addHAJGrass(on: root)
        addHAJButterfly(on: root)
        addHAJStone(on: root)
        addHAJSoil(on: root)
        addHAJCloth(on: root)
        addHAJBase(on: root)
        addHAJShadow(on: root)
        polishSoftTackShopCounterMossCrestMaterials(on: root)
    }

    private static func addHAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopCounterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAJStems(on root: SCNNode) {
        if root.childNode(withName: "htHAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopCounterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopCounterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAJBees(on root: SCNNode) {
        if root.childNode(withName: "htHAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopCounterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAJDew(on root: SCNNode) {
        if root.childNode(withName: "htHAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopCounterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopCounterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopCounterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAJStone(on root: SCNNode) {
        if root.childNode(withName: "htHAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopCounterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopCounterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopCounterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAJBase(on root: SCNNode) {
        if root.childNode(withName: "htHAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopCounterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopCounterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopCounterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
