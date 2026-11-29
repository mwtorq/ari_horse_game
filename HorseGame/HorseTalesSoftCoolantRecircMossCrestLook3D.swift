import SceneKit
import UIKit

/// Soft HT SoftCoolantRecircMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolantRecircMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJYBlooms(on: root)
        addEJYStems(on: root)
        addEJYLeaves(on: root)
        addEJYBees(on: root)
        addEJYDew(on: root)
        addEJYGrass(on: root)
        addEJYButterfly(on: root)
        addEJYStone(on: root)
        addEJYSoil(on: root)
        addEJYCloth(on: root)
        addEJYBase(on: root)
        addEJYShadow(on: root)
        polishSoftCoolantRecircMossCrestMaterials(on: root)
    }

    private static func addEJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolantRecircMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJYStems(on root: SCNNode) {
        if root.childNode(withName: "htEJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolantRecircMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolantRecircMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJYBees(on root: SCNNode) {
        if root.childNode(withName: "htEJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolantRecircMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJYDew(on root: SCNNode) {
        if root.childNode(withName: "htEJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolantRecircMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolantRecircMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolantRecircMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJYStone(on root: SCNNode) {
        if root.childNode(withName: "htEJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolantRecircMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoolantRecircMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoolantRecircMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJYBase(on root: SCNNode) {
        if root.childNode(withName: "htEJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoolantRecircMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoolantRecircMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolantRecircMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
