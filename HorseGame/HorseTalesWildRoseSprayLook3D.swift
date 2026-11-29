import SceneKit
import UIKit

/// Soft HT WildRoseSpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWildRoseSprayLook3D {

    static func applyAll(on root: SCNNode) {
        addWrsBlooms(on: root)
        addWrsStems(on: root)
        addWrsLeaves(on: root)
        addWrsBees(on: root)
        addWrsDew(on: root)
        addWrsGrass(on: root)
        addWrsButterfly(on: root)
        addWrsStone(on: root)
        addWrsSoil(on: root)
        addWrsCloth(on: root)
        addWrsBase(on: root)
        addWrsShadow(on: root)
        polishWildRoseSprayMaterials(on: root)
    }

    private static func addWrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.wildRoseSprayBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.2, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWrsStems(on root: SCNNode) {
        if root.childNode(withName: "htWrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.wildRoseSprayStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.1, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.wildRoseSprayLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.23, p.z + 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWrsBees(on root: SCNNode) {
        if root.childNode(withName: "htWrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.wildRoseSprayBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.3, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWrsDew(on root: SCNNode) {
        if root.childNode(withName: "htWrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.wildRoseSprayDew(index: i)
            d.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.08, 0.12, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htWrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.wildRoseSprayGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.22, p.z + 0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.wildRoseSprayButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.36, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWrsStone(on root: SCNNode) {
        if root.childNode(withName: "htWrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.wildRoseSprayStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + 0.6)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htWrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsSoil"
        let p = WorldCoords3D.place(.orchard)
        let so = GeometryKit3D.wildRoseSpraySoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + 0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htWrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.wildRoseSprayCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWrsBase(on root: SCNNode) {
        if root.childNode(withName: "htWrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.wildRoseSprayBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htWrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrsShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.wildRoseSprayShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWildRoseSprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
