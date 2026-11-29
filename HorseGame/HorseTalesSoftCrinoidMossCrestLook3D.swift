import SceneKit
import UIKit

/// Soft HT SoftCrinoidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrinoidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJeiBlooms(on: root)
        addJeiStems(on: root)
        addJeiLeaves(on: root)
        addJeiBees(on: root)
        addJeiDew(on: root)
        addJeiGrass(on: root)
        addJeiButterfly(on: root)
        addJeiStone(on: root)
        addJeiSoil(on: root)
        addJeiCloth(on: root)
        addJeiBase(on: root)
        addJeiShadow(on: root)
        polishSoftCrinoidMossCrestMaterials(on: root)
    }

    private static func addJeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrinoidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJeiStems(on root: SCNNode) {
        if root.childNode(withName: "htJeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrinoidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrinoidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJeiBees(on root: SCNNode) {
        if root.childNode(withName: "htJeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrinoidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJeiDew(on root: SCNNode) {
        if root.childNode(withName: "htJeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrinoidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrinoidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrinoidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJeiStone(on root: SCNNode) {
        if root.childNode(withName: "htJeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrinoidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrinoidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrinoidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJeiBase(on root: SCNNode) {
        if root.childNode(withName: "htJeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrinoidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJeiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrinoidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrinoidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
