import SceneKit
import UIKit

/// Soft HT SoftThatchScarifierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThatchScarifierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOXBlooms(on: root)
        addDOXStems(on: root)
        addDOXLeaves(on: root)
        addDOXBees(on: root)
        addDOXDew(on: root)
        addDOXGrass(on: root)
        addDOXButterfly(on: root)
        addDOXStone(on: root)
        addDOXSoil(on: root)
        addDOXCloth(on: root)
        addDOXBase(on: root)
        addDOXShadow(on: root)
        polishSoftThatchScarifierMossCrestMaterials(on: root)
    }

    private static func addDOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThatchScarifierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOXStems(on root: SCNNode) {
        if root.childNode(withName: "htDOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThatchScarifierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThatchScarifierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOXBees(on root: SCNNode) {
        if root.childNode(withName: "htDOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThatchScarifierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOXDew(on root: SCNNode) {
        if root.childNode(withName: "htDOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThatchScarifierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThatchScarifierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThatchScarifierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOXStone(on root: SCNNode) {
        if root.childNode(withName: "htDOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThatchScarifierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchScarifierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchScarifierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOXBase(on root: SCNNode) {
        if root.childNode(withName: "htDOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchScarifierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchScarifierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThatchScarifierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
