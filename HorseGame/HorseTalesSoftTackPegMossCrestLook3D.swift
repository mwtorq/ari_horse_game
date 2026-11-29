import SceneKit
import UIKit

/// Soft HT SoftTackPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRquBlooms(on: root)
        addRquStems(on: root)
        addRquLeaves(on: root)
        addRquBees(on: root)
        addRquDew(on: root)
        addRquGrass(on: root)
        addRquButterfly(on: root)
        addRquStone(on: root)
        addRquSoil(on: root)
        addRquCloth(on: root)
        addRquBase(on: root)
        addRquShadow(on: root)
        polishSoftTackPegMossCrestMaterials(on: root)
    }

    private static func addRquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRquStems(on root: SCNNode) {
        if root.childNode(withName: "htRquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRquBees(on root: SCNNode) {
        if root.childNode(withName: "htRquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRquDew(on root: SCNNode) {
        if root.childNode(withName: "htRquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRquGrass(on root: SCNNode) {
        if root.childNode(withName: "htRquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRquStone(on root: SCNNode) {
        if root.childNode(withName: "htRquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRquSoil(on root: SCNNode) {
        if root.childNode(withName: "htRquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRquCloth(on root: SCNNode) {
        if root.childNode(withName: "htRquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRquBase(on root: SCNNode) {
        if root.childNode(withName: "htRquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRquShadow(on root: SCNNode) {
        if root.childNode(withName: "htRquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRquShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
