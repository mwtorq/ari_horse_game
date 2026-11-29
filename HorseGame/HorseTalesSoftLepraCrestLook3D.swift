import SceneKit
import UIKit

/// Soft HT SoftLepraCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLepraCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZgwBlooms(on: root)
        addZgwStems(on: root)
        addZgwLeaves(on: root)
        addZgwBees(on: root)
        addZgwDew(on: root)
        addZgwGrass(on: root)
        addZgwButterfly(on: root)
        addZgwStone(on: root)
        addZgwSoil(on: root)
        addZgwCloth(on: root)
        addZgwBase(on: root)
        addZgwShadow(on: root)
        polishSoftLepraCrestMaterials(on: root)
    }

    private static func addZgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLepraCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZgwStems(on root: SCNNode) {
        if root.childNode(withName: "htZgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLepraCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLepraCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZgwBees(on root: SCNNode) {
        if root.childNode(withName: "htZgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLepraCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZgwDew(on root: SCNNode) {
        if root.childNode(withName: "htZgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLepraCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLepraCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLepraCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZgwStone(on root: SCNNode) {
        if root.childNode(withName: "htZgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLepraCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepraCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepraCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZgwBase(on root: SCNNode) {
        if root.childNode(withName: "htZgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepraCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZgwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepraCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLepraCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
