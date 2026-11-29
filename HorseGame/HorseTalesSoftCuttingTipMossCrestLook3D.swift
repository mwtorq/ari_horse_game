import SceneKit
import UIKit

/// Soft HT SoftCuttingTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuttingTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWXBlooms(on: root)
        addEWXStems(on: root)
        addEWXLeaves(on: root)
        addEWXBees(on: root)
        addEWXDew(on: root)
        addEWXGrass(on: root)
        addEWXButterfly(on: root)
        addEWXStone(on: root)
        addEWXSoil(on: root)
        addEWXCloth(on: root)
        addEWXBase(on: root)
        addEWXShadow(on: root)
        polishSoftCuttingTipMossCrestMaterials(on: root)
    }

    private static func addEWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuttingTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWXStems(on root: SCNNode) {
        if root.childNode(withName: "htEWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuttingTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuttingTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWXBees(on root: SCNNode) {
        if root.childNode(withName: "htEWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuttingTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWXDew(on root: SCNNode) {
        if root.childNode(withName: "htEWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuttingTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuttingTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuttingTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWXStone(on root: SCNNode) {
        if root.childNode(withName: "htEWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuttingTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCuttingTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCuttingTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWXBase(on root: SCNNode) {
        if root.childNode(withName: "htEWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCuttingTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCuttingTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuttingTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
