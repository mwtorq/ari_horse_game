import SceneKit
import UIKit

/// Soft HT SoftCurrantRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurrantRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKQBlooms(on: root)
        addAKQStems(on: root)
        addAKQLeaves(on: root)
        addAKQBees(on: root)
        addAKQDew(on: root)
        addAKQGrass(on: root)
        addAKQButterfly(on: root)
        addAKQStone(on: root)
        addAKQSoil(on: root)
        addAKQCloth(on: root)
        addAKQBase(on: root)
        addAKQShadow(on: root)
        polishSoftCurrantRowMossCrestMaterials(on: root)
    }

    private static func addAKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurrantRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKQStems(on root: SCNNode) {
        if root.childNode(withName: "htAKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurrantRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurrantRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKQBees(on root: SCNNode) {
        if root.childNode(withName: "htAKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurrantRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKQDew(on root: SCNNode) {
        if root.childNode(withName: "htAKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurrantRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurrantRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurrantRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKQStone(on root: SCNNode) {
        if root.childNode(withName: "htAKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurrantRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurrantRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurrantRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKQBase(on root: SCNNode) {
        if root.childNode(withName: "htAKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurrantRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurrantRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurrantRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
