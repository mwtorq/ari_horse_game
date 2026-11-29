import SceneKit
import UIKit

/// Soft HT SoftAutumnLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutumnLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOasBlooms(on: root)
        addOasStems(on: root)
        addOasLeaves(on: root)
        addOasBees(on: root)
        addOasDew(on: root)
        addOasGrass(on: root)
        addOasButterfly(on: root)
        addOasStone(on: root)
        addOasSoil(on: root)
        addOasCloth(on: root)
        addOasBase(on: root)
        addOasShadow(on: root)
        polishSoftAutumnLeafMossCrestMaterials(on: root)
    }

    private static func addOasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutumnLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOasStems(on root: SCNNode) {
        if root.childNode(withName: "htOasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutumnLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutumnLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOasBees(on root: SCNNode) {
        if root.childNode(withName: "htOasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutumnLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOasDew(on root: SCNNode) {
        if root.childNode(withName: "htOasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutumnLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOasGrass(on root: SCNNode) {
        if root.childNode(withName: "htOasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutumnLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutumnLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOasStone(on root: SCNNode) {
        if root.childNode(withName: "htOasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutumnLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOasSoil(on root: SCNNode) {
        if root.childNode(withName: "htOasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAutumnLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOasCloth(on root: SCNNode) {
        if root.childNode(withName: "htOasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAutumnLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOasBase(on root: SCNNode) {
        if root.childNode(withName: "htOasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAutumnLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOasShadow(on root: SCNNode) {
        if root.childNode(withName: "htOasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOasShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAutumnLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutumnLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
