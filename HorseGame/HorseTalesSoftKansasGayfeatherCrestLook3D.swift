import SceneKit
import UIKit

/// Soft HT SoftKansasGayfeatherCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKansasGayfeatherCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKgcBlooms(on: root)
        addKgcStems(on: root)
        addKgcLeaves(on: root)
        addKgcBees(on: root)
        addKgcDew(on: root)
        addKgcGrass(on: root)
        addKgcButterfly(on: root)
        addKgcStone(on: root)
        addKgcSoil(on: root)
        addKgcCloth(on: root)
        addKgcBase(on: root)
        addKgcShadow(on: root)
        polishSoftKansasGayfeatherCrestMaterials(on: root)
    }

    private static func addKgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKansasGayfeatherCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgcStems(on root: SCNNode) {
        if root.childNode(withName: "htKgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKansasGayfeatherCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKansasGayfeatherCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKgcBees(on root: SCNNode) {
        if root.childNode(withName: "htKgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKansasGayfeatherCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgcDew(on root: SCNNode) {
        if root.childNode(withName: "htKgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKansasGayfeatherCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htKgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKansasGayfeatherCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKansasGayfeatherCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgcStone(on root: SCNNode) {
        if root.childNode(withName: "htKgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKansasGayfeatherCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htKgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKansasGayfeatherCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htKgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKansasGayfeatherCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgcBase(on root: SCNNode) {
        if root.childNode(withName: "htKgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKansasGayfeatherCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htKgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKansasGayfeatherCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKansasGayfeatherCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
