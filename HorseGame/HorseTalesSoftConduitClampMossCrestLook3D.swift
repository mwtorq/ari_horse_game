import SceneKit
import UIKit

/// Soft HT SoftConduitClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConduitClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAYBlooms(on: root)
        addEAYStems(on: root)
        addEAYLeaves(on: root)
        addEAYBees(on: root)
        addEAYDew(on: root)
        addEAYGrass(on: root)
        addEAYButterfly(on: root)
        addEAYStone(on: root)
        addEAYSoil(on: root)
        addEAYCloth(on: root)
        addEAYBase(on: root)
        addEAYShadow(on: root)
        polishSoftConduitClampMossCrestMaterials(on: root)
    }

    private static func addEAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softConduitClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAYStems(on root: SCNNode) {
        if root.childNode(withName: "htEAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softConduitClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softConduitClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAYBees(on root: SCNNode) {
        if root.childNode(withName: "htEAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softConduitClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAYDew(on root: SCNNode) {
        if root.childNode(withName: "htEAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softConduitClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softConduitClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softConduitClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAYStone(on root: SCNNode) {
        if root.childNode(withName: "htEAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softConduitClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConduitClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConduitClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAYBase(on root: SCNNode) {
        if root.childNode(withName: "htEAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConduitClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConduitClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConduitClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
