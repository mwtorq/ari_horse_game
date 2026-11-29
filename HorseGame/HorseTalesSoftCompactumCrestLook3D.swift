import SceneKit
import UIKit

/// Soft HT SoftCompactumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompactumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYkkBlooms(on: root)
        addYkkStems(on: root)
        addYkkLeaves(on: root)
        addYkkBees(on: root)
        addYkkDew(on: root)
        addYkkGrass(on: root)
        addYkkButterfly(on: root)
        addYkkStone(on: root)
        addYkkSoil(on: root)
        addYkkCloth(on: root)
        addYkkBase(on: root)
        addYkkShadow(on: root)
        polishSoftCompactumCrestMaterials(on: root)
    }

    private static func addYkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompactumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkkStems(on root: SCNNode) {
        if root.childNode(withName: "htYkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompactumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompactumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYkkBees(on root: SCNNode) {
        if root.childNode(withName: "htYkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompactumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkkDew(on root: SCNNode) {
        if root.childNode(withName: "htYkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompactumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htYkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompactumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompactumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkkStone(on root: SCNNode) {
        if root.childNode(withName: "htYkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompactumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htYkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompactumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htYkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompactumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkkBase(on root: SCNNode) {
        if root.childNode(withName: "htYkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompactumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htYkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompactumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompactumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
