import SceneKit
import UIKit

/// Soft HT SoftLeafyBrainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafyBrainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSuuBlooms(on: root)
        addSuuStems(on: root)
        addSuuLeaves(on: root)
        addSuuBees(on: root)
        addSuuDew(on: root)
        addSuuGrass(on: root)
        addSuuButterfly(on: root)
        addSuuStone(on: root)
        addSuuSoil(on: root)
        addSuuCloth(on: root)
        addSuuBase(on: root)
        addSuuShadow(on: root)
        polishSoftLeafyBrainCrestMaterials(on: root)
    }

    private static func addSuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafyBrainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuuStems(on root: SCNNode) {
        if root.childNode(withName: "htSuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafyBrainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafyBrainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSuuBees(on root: SCNNode) {
        if root.childNode(withName: "htSuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafyBrainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuuDew(on root: SCNNode) {
        if root.childNode(withName: "htSuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafyBrainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafyBrainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafyBrainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuuStone(on root: SCNNode) {
        if root.childNode(withName: "htSuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafyBrainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeafyBrainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeafyBrainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuuBase(on root: SCNNode) {
        if root.childNode(withName: "htSuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeafyBrainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeafyBrainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafyBrainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
