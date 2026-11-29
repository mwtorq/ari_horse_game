import SceneKit
import UIKit

/// Soft HT TrilliumStar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTrilliumStarLook3D {

    static func applyAll(on root: SCNNode) {
        addTrsBlooms(on: root)
        addTrsStems(on: root)
        addTrsLeaves(on: root)
        addTrsBees(on: root)
        addTrsDew(on: root)
        addTrsGrass(on: root)
        addTrsButterfly(on: root)
        addTrsStone(on: root)
        addTrsSoil(on: root)
        addTrsCloth(on: root)
        addTrsBase(on: root)
        addTrsShadow(on: root)
        polishTrilliumStarMaterials(on: root)
    }

    private static func addTrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.trilliumStarBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.12, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrsStems(on root: SCNNode) {
        if root.childNode(withName: "htTrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.trilliumStarStem(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.06, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.trilliumStarLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.15, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrsBees(on root: SCNNode) {
        if root.childNode(withName: "htTrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.trilliumStarBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.22, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrsDew(on root: SCNNode) {
        if root.childNode(withName: "htTrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.trilliumStarDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.07, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.trilliumStarGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.13999999999999999, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.trilliumStarButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.28, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrsStone(on root: SCNNode) {
        if root.childNode(withName: "htTrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.trilliumStarStone(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.trilliumStarSoil()
        so.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.trilliumStarCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTrsBase(on root: SCNNode) {
        if root.childNode(withName: "htTrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.trilliumStarBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrsShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.trilliumStarShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTrilliumStarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
