import SceneKit
import UIKit

/// Soft HT SoftCandleSnuffCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandleSnuffCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTuuBlooms(on: root)
        addTuuStems(on: root)
        addTuuLeaves(on: root)
        addTuuBees(on: root)
        addTuuDew(on: root)
        addTuuGrass(on: root)
        addTuuButterfly(on: root)
        addTuuStone(on: root)
        addTuuSoil(on: root)
        addTuuCloth(on: root)
        addTuuBase(on: root)
        addTuuShadow(on: root)
        polishSoftCandleSnuffCrestMaterials(on: root)
    }

    private static func addTuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandleSnuffCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTuuStems(on root: SCNNode) {
        if root.childNode(withName: "htTuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandleSnuffCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandleSnuffCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTuuBees(on root: SCNNode) {
        if root.childNode(withName: "htTuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandleSnuffCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTuuDew(on root: SCNNode) {
        if root.childNode(withName: "htTuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandleSnuffCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htTuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandleSnuffCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandleSnuffCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTuuStone(on root: SCNNode) {
        if root.childNode(withName: "htTuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandleSnuffCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htTuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCandleSnuffCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htTuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCandleSnuffCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTuuBase(on root: SCNNode) {
        if root.childNode(withName: "htTuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCandleSnuffCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htTuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTuuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCandleSnuffCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandleSnuffCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
