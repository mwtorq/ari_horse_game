import SceneKit
import UIKit

/// Soft HT SoftCandyCaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandyCaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEyjBlooms(on: root)
        addEyjStems(on: root)
        addEyjLeaves(on: root)
        addEyjBees(on: root)
        addEyjDew(on: root)
        addEyjGrass(on: root)
        addEyjButterfly(on: root)
        addEyjStone(on: root)
        addEyjSoil(on: root)
        addEyjCloth(on: root)
        addEyjBase(on: root)
        addEyjShadow(on: root)
        polishSoftCandyCaneMossCrestMaterials(on: root)
    }

    private static func addEyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandyCaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyjStems(on root: SCNNode) {
        if root.childNode(withName: "htEyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandyCaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandyCaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEyjBees(on root: SCNNode) {
        if root.childNode(withName: "htEyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandyCaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyjDew(on root: SCNNode) {
        if root.childNode(withName: "htEyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandyCaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htEyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandyCaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandyCaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyjStone(on root: SCNNode) {
        if root.childNode(withName: "htEyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandyCaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htEyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCandyCaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htEyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCandyCaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyjBase(on root: SCNNode) {
        if root.childNode(withName: "htEyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCandyCaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htEyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCandyCaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandyCaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
