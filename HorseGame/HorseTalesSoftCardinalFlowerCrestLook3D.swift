import SceneKit
import UIKit

/// Soft HT SoftCardinalFlowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalFlowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCfxBlooms(on: root)
        addCfxStems(on: root)
        addCfxLeaves(on: root)
        addCfxBees(on: root)
        addCfxDew(on: root)
        addCfxGrass(on: root)
        addCfxButterfly(on: root)
        addCfxStone(on: root)
        addCfxSoil(on: root)
        addCfxCloth(on: root)
        addCfxBase(on: root)
        addCfxShadow(on: root)
        polishSoftCardinalFlowerCrestMaterials(on: root)
    }

    private static func addCfxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalFlowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfxStems(on root: SCNNode) {
        if root.childNode(withName: "htCfxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalFlowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalFlowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfxBees(on root: SCNNode) {
        if root.childNode(withName: "htCfxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalFlowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfxDew(on root: SCNNode) {
        if root.childNode(withName: "htCfxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalFlowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalFlowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalFlowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfxStone(on root: SCNNode) {
        if root.childNode(withName: "htCfxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalFlowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfxBase(on root: SCNNode) {
        if root.childNode(withName: "htCfxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalFlowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
