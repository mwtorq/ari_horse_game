import SceneKit
import UIKit

/// Soft HT SoftPonyHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonyHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZBBlooms(on: root)
        addBZBStems(on: root)
        addBZBLeaves(on: root)
        addBZBBees(on: root)
        addBZBDew(on: root)
        addBZBGrass(on: root)
        addBZBButterfly(on: root)
        addBZBStone(on: root)
        addBZBSoil(on: root)
        addBZBCloth(on: root)
        addBZBBase(on: root)
        addBZBShadow(on: root)
        polishSoftPonyHarnessMossCrestMaterials(on: root)
    }

    private static func addBZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonyHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZBStems(on root: SCNNode) {
        if root.childNode(withName: "htBZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonyHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonyHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZBBees(on root: SCNNode) {
        if root.childNode(withName: "htBZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonyHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZBDew(on root: SCNNode) {
        if root.childNode(withName: "htBZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonyHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonyHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonyHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZBStone(on root: SCNNode) {
        if root.childNode(withName: "htBZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonyHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonyHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonyHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZBBase(on root: SCNNode) {
        if root.childNode(withName: "htBZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonyHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonyHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonyHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
