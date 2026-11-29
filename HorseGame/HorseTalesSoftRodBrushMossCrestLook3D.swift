import SceneKit
import UIKit

/// Soft HT SoftRodBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIQBlooms(on: root)
        addKIQStems(on: root)
        addKIQLeaves(on: root)
        addKIQBees(on: root)
        addKIQDew(on: root)
        addKIQGrass(on: root)
        addKIQButterfly(on: root)
        addKIQStone(on: root)
        addKIQSoil(on: root)
        addKIQCloth(on: root)
        addKIQBase(on: root)
        addKIQShadow(on: root)
        polishSoftRodBrushMossCrestMaterials(on: root)
    }

    private static func addKIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIQStems(on root: SCNNode) {
        if root.childNode(withName: "htKIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIQBees(on root: SCNNode) {
        if root.childNode(withName: "htKIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIQDew(on root: SCNNode) {
        if root.childNode(withName: "htKIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIQStone(on root: SCNNode) {
        if root.childNode(withName: "htKIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIQBase(on root: SCNNode) {
        if root.childNode(withName: "htKIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
