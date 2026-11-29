import SceneKit
import UIKit

/// Soft HT SoftUplandPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUplandPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUpcBlooms(on: root)
        addUpcStems(on: root)
        addUpcLeaves(on: root)
        addUpcBees(on: root)
        addUpcDew(on: root)
        addUpcGrass(on: root)
        addUpcButterfly(on: root)
        addUpcStone(on: root)
        addUpcSoil(on: root)
        addUpcCloth(on: root)
        addUpcBase(on: root)
        addUpcShadow(on: root)
        polishSoftUplandPrairieCrestMaterials(on: root)
    }

    private static func addUpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softUplandPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpcStems(on root: SCNNode) {
        if root.childNode(withName: "htUpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softUplandPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softUplandPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUpcBees(on root: SCNNode) {
        if root.childNode(withName: "htUpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softUplandPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpcDew(on root: SCNNode) {
        if root.childNode(withName: "htUpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softUplandPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htUpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softUplandPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softUplandPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpcStone(on root: SCNNode) {
        if root.childNode(withName: "htUpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softUplandPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htUpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUplandPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htUpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUplandPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpcBase(on root: SCNNode) {
        if root.childNode(withName: "htUpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUplandPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htUpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUplandPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUplandPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
