import SceneKit
import UIKit

/// Soft HT SoftStickyBunCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickyBunCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStdBlooms(on: root)
        addStdStems(on: root)
        addStdLeaves(on: root)
        addStdBees(on: root)
        addStdDew(on: root)
        addStdGrass(on: root)
        addStdButterfly(on: root)
        addStdStone(on: root)
        addStdSoil(on: root)
        addStdCloth(on: root)
        addStdBase(on: root)
        addStdShadow(on: root)
        polishSoftStickyBunCrestMaterials(on: root)
    }

    private static func addStdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickyBunCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStdStems(on root: SCNNode) {
        if root.childNode(withName: "htStdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickyBunCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickyBunCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStdBees(on root: SCNNode) {
        if root.childNode(withName: "htStdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickyBunCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStdDew(on root: SCNNode) {
        if root.childNode(withName: "htStdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickyBunCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStdGrass(on root: SCNNode) {
        if root.childNode(withName: "htStdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickyBunCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickyBunCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStdStone(on root: SCNNode) {
        if root.childNode(withName: "htStdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickyBunCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStdSoil(on root: SCNNode) {
        if root.childNode(withName: "htStdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyBunCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStdCloth(on root: SCNNode) {
        if root.childNode(withName: "htStdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyBunCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStdBase(on root: SCNNode) {
        if root.childNode(withName: "htStdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyBunCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStdShadow(on root: SCNNode) {
        if root.childNode(withName: "htStdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStdShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyBunCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickyBunCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
