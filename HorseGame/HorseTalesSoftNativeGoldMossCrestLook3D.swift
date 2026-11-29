import SceneKit
import UIKit

/// Soft HT SoftNativeGoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNativeGoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRyiBlooms(on: root)
        addRyiStems(on: root)
        addRyiLeaves(on: root)
        addRyiBees(on: root)
        addRyiDew(on: root)
        addRyiGrass(on: root)
        addRyiButterfly(on: root)
        addRyiStone(on: root)
        addRyiSoil(on: root)
        addRyiCloth(on: root)
        addRyiBase(on: root)
        addRyiShadow(on: root)
        polishSoftNativeGoldMossCrestMaterials(on: root)
    }

    private static func addRyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNativeGoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyiStems(on root: SCNNode) {
        if root.childNode(withName: "htRyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNativeGoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNativeGoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRyiBees(on root: SCNNode) {
        if root.childNode(withName: "htRyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNativeGoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyiDew(on root: SCNNode) {
        if root.childNode(withName: "htRyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNativeGoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNativeGoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNativeGoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyiStone(on root: SCNNode) {
        if root.childNode(withName: "htRyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNativeGoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNativeGoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNativeGoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyiBase(on root: SCNNode) {
        if root.childNode(withName: "htRyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNativeGoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNativeGoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNativeGoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
