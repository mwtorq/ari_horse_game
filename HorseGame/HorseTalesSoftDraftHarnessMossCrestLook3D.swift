import SceneKit
import UIKit

/// Soft HT SoftDraftHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDraftHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYQBlooms(on: root)
        addBYQStems(on: root)
        addBYQLeaves(on: root)
        addBYQBees(on: root)
        addBYQDew(on: root)
        addBYQGrass(on: root)
        addBYQButterfly(on: root)
        addBYQStone(on: root)
        addBYQSoil(on: root)
        addBYQCloth(on: root)
        addBYQBase(on: root)
        addBYQShadow(on: root)
        polishSoftDraftHarnessMossCrestMaterials(on: root)
    }

    private static func addBYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDraftHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYQStems(on root: SCNNode) {
        if root.childNode(withName: "htBYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDraftHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDraftHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYQBees(on root: SCNNode) {
        if root.childNode(withName: "htBYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDraftHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYQDew(on root: SCNNode) {
        if root.childNode(withName: "htBYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDraftHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDraftHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDraftHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYQStone(on root: SCNNode) {
        if root.childNode(withName: "htBYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDraftHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDraftHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDraftHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYQBase(on root: SCNNode) {
        if root.childNode(withName: "htBYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDraftHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDraftHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDraftHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
