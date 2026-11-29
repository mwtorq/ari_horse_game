import SceneKit
import UIKit

/// Soft HT SoftReinSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUYBlooms(on: root)
        addHUYStems(on: root)
        addHUYLeaves(on: root)
        addHUYBees(on: root)
        addHUYDew(on: root)
        addHUYGrass(on: root)
        addHUYButterfly(on: root)
        addHUYStone(on: root)
        addHUYSoil(on: root)
        addHUYCloth(on: root)
        addHUYBase(on: root)
        addHUYShadow(on: root)
        polishSoftReinSignMossCrestMaterials(on: root)
    }

    private static func addHUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUYStems(on root: SCNNode) {
        if root.childNode(withName: "htHUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUYBees(on root: SCNNode) {
        if root.childNode(withName: "htHUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUYDew(on root: SCNNode) {
        if root.childNode(withName: "htHUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUYStone(on root: SCNNode) {
        if root.childNode(withName: "htHUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUYBase(on root: SCNNode) {
        if root.childNode(withName: "htHUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
