import SceneKit
import UIKit

/// Soft HT SoftCrownJewelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownJewelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGXBlooms(on: root)
        addJGXStems(on: root)
        addJGXLeaves(on: root)
        addJGXBees(on: root)
        addJGXDew(on: root)
        addJGXGrass(on: root)
        addJGXButterfly(on: root)
        addJGXStone(on: root)
        addJGXSoil(on: root)
        addJGXCloth(on: root)
        addJGXBase(on: root)
        addJGXShadow(on: root)
        polishSoftCrownJewelMossCrestMaterials(on: root)
    }

    private static func addJGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownJewelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGXStems(on root: SCNNode) {
        if root.childNode(withName: "htJGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownJewelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownJewelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGXBees(on root: SCNNode) {
        if root.childNode(withName: "htJGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownJewelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGXDew(on root: SCNNode) {
        if root.childNode(withName: "htJGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownJewelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownJewelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownJewelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGXStone(on root: SCNNode) {
        if root.childNode(withName: "htJGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownJewelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownJewelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownJewelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGXBase(on root: SCNNode) {
        if root.childNode(withName: "htJGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownJewelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownJewelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownJewelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
