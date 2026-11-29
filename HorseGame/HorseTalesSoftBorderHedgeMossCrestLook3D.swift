import SceneKit
import UIKit

/// Soft HT SoftBorderHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBorderHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIsxBlooms(on: root)
        addIsxStems(on: root)
        addIsxLeaves(on: root)
        addIsxBees(on: root)
        addIsxDew(on: root)
        addIsxGrass(on: root)
        addIsxButterfly(on: root)
        addIsxStone(on: root)
        addIsxSoil(on: root)
        addIsxCloth(on: root)
        addIsxBase(on: root)
        addIsxShadow(on: root)
        polishSoftBorderHedgeMossCrestMaterials(on: root)
    }

    private static func addIsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBorderHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsxStems(on root: SCNNode) {
        if root.childNode(withName: "htIsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBorderHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBorderHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIsxBees(on root: SCNNode) {
        if root.childNode(withName: "htIsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBorderHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsxDew(on root: SCNNode) {
        if root.childNode(withName: "htIsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBorderHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htIsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBorderHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBorderHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsxStone(on root: SCNNode) {
        if root.childNode(withName: "htIsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBorderHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htIsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBorderHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htIsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBorderHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsxBase(on root: SCNNode) {
        if root.childNode(withName: "htIsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBorderHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htIsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBorderHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBorderHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
