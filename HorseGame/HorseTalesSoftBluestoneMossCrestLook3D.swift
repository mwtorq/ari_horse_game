import SceneKit
import UIKit

/// Soft HT SoftBluestoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluestoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGsxBlooms(on: root)
        addGsxStems(on: root)
        addGsxLeaves(on: root)
        addGsxBees(on: root)
        addGsxDew(on: root)
        addGsxGrass(on: root)
        addGsxButterfly(on: root)
        addGsxStone(on: root)
        addGsxSoil(on: root)
        addGsxCloth(on: root)
        addGsxBase(on: root)
        addGsxShadow(on: root)
        polishSoftBluestoneMossCrestMaterials(on: root)
    }

    private static func addGsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluestoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsxStems(on root: SCNNode) {
        if root.childNode(withName: "htGsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluestoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluestoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGsxBees(on root: SCNNode) {
        if root.childNode(withName: "htGsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluestoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsxDew(on root: SCNNode) {
        if root.childNode(withName: "htGsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluestoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htGsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluestoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluestoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsxStone(on root: SCNNode) {
        if root.childNode(withName: "htGsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluestoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htGsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluestoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htGsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluestoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsxBase(on root: SCNNode) {
        if root.childNode(withName: "htGsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluestoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htGsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsxShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluestoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluestoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
