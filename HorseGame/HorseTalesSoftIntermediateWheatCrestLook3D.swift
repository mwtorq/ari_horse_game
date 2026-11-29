import SceneKit
import UIKit

/// Soft HT SoftIntermediateWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIntermediateWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIwgBlooms(on: root)
        addIwgStems(on: root)
        addIwgLeaves(on: root)
        addIwgBees(on: root)
        addIwgDew(on: root)
        addIwgGrass(on: root)
        addIwgButterfly(on: root)
        addIwgStone(on: root)
        addIwgSoil(on: root)
        addIwgCloth(on: root)
        addIwgBase(on: root)
        addIwgShadow(on: root)
        polishSoftIntermediateWheatCrestMaterials(on: root)
    }

    private static func addIwgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softIntermediateWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwgStems(on root: SCNNode) {
        if root.childNode(withName: "htIwgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softIntermediateWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softIntermediateWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwgBees(on root: SCNNode) {
        if root.childNode(withName: "htIwgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softIntermediateWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwgDew(on root: SCNNode) {
        if root.childNode(withName: "htIwgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softIntermediateWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwgGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softIntermediateWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softIntermediateWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwgStone(on root: SCNNode) {
        if root.childNode(withName: "htIwgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softIntermediateWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwgSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIntermediateWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwgCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIntermediateWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwgBase(on root: SCNNode) {
        if root.childNode(withName: "htIwgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIntermediateWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwgShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwgShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIntermediateWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIntermediateWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
