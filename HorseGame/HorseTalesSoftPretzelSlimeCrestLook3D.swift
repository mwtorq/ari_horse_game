import SceneKit
import UIKit

/// Soft HT SoftPretzelSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPretzelSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUpwBlooms(on: root)
        addUpwStems(on: root)
        addUpwLeaves(on: root)
        addUpwBees(on: root)
        addUpwDew(on: root)
        addUpwGrass(on: root)
        addUpwButterfly(on: root)
        addUpwStone(on: root)
        addUpwSoil(on: root)
        addUpwCloth(on: root)
        addUpwBase(on: root)
        addUpwShadow(on: root)
        polishSoftPretzelSlimeCrestMaterials(on: root)
    }

    private static func addUpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPretzelSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpwStems(on root: SCNNode) {
        if root.childNode(withName: "htUpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPretzelSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPretzelSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUpwBees(on root: SCNNode) {
        if root.childNode(withName: "htUpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPretzelSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpwDew(on root: SCNNode) {
        if root.childNode(withName: "htUpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPretzelSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPretzelSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPretzelSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpwStone(on root: SCNNode) {
        if root.childNode(withName: "htUpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPretzelSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPretzelSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPretzelSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpwBase(on root: SCNNode) {
        if root.childNode(withName: "htUpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPretzelSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPretzelSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPretzelSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
