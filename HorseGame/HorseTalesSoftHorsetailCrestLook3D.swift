import SceneKit
import UIKit

/// Soft HT SoftHorsetailCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsetailCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPaaBlooms(on: root)
        addPaaStems(on: root)
        addPaaLeaves(on: root)
        addPaaBees(on: root)
        addPaaDew(on: root)
        addPaaGrass(on: root)
        addPaaButterfly(on: root)
        addPaaStone(on: root)
        addPaaSoil(on: root)
        addPaaCloth(on: root)
        addPaaBase(on: root)
        addPaaShadow(on: root)
        polishSoftHorsetailCrestMaterials(on: root)
    }

    private static func addPaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsetailCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaaStems(on root: SCNNode) {
        if root.childNode(withName: "htPaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsetailCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsetailCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPaaBees(on root: SCNNode) {
        if root.childNode(withName: "htPaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsetailCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaaDew(on root: SCNNode) {
        if root.childNode(withName: "htPaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsetailCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htPaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsetailCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsetailCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaaStone(on root: SCNNode) {
        if root.childNode(withName: "htPaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsetailCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htPaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsetailCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htPaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsetailCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaaBase(on root: SCNNode) {
        if root.childNode(withName: "htPaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsetailCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsetailCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsetailCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
