import SceneKit
import UIKit

/// Soft HT SoftDesertBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesertBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbwBlooms(on: root)
        addDbwStems(on: root)
        addDbwLeaves(on: root)
        addDbwBees(on: root)
        addDbwDew(on: root)
        addDbwGrass(on: root)
        addDbwButterfly(on: root)
        addDbwStone(on: root)
        addDbwSoil(on: root)
        addDbwCloth(on: root)
        addDbwBase(on: root)
        addDbwShadow(on: root)
        polishSoftDesertBlazingCrestMaterials(on: root)
    }

    private static func addDbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesertBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbwStems(on root: SCNNode) {
        if root.childNode(withName: "htDbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesertBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesertBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbwBees(on root: SCNNode) {
        if root.childNode(withName: "htDbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesertBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbwDew(on root: SCNNode) {
        if root.childNode(withName: "htDbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesertBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesertBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesertBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbwStone(on root: SCNNode) {
        if root.childNode(withName: "htDbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesertBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbwBase(on root: SCNNode) {
        if root.childNode(withName: "htDbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesertBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
