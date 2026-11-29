import SceneKit
import UIKit

/// Soft HT SoftCopingSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCopingSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCXBlooms(on: root)
        addDCXStems(on: root)
        addDCXLeaves(on: root)
        addDCXBees(on: root)
        addDCXDew(on: root)
        addDCXGrass(on: root)
        addDCXButterfly(on: root)
        addDCXStone(on: root)
        addDCXSoil(on: root)
        addDCXCloth(on: root)
        addDCXBase(on: root)
        addDCXShadow(on: root)
        polishSoftCopingSawMossCrestMaterials(on: root)
    }

    private static func addDCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCopingSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCXStems(on root: SCNNode) {
        if root.childNode(withName: "htDCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCopingSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCopingSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCXBees(on root: SCNNode) {
        if root.childNode(withName: "htDCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCopingSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCXDew(on root: SCNNode) {
        if root.childNode(withName: "htDCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCopingSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCopingSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCopingSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCXStone(on root: SCNNode) {
        if root.childNode(withName: "htDCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCopingSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCopingSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCopingSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCXBase(on root: SCNNode) {
        if root.childNode(withName: "htDCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCopingSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCopingSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCopingSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
