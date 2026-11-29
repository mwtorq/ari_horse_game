import SceneKit
import UIKit

/// Soft HT SoftRedRaspberrySlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedRaspberrySlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWpwBlooms(on: root)
        addWpwStems(on: root)
        addWpwLeaves(on: root)
        addWpwBees(on: root)
        addWpwDew(on: root)
        addWpwGrass(on: root)
        addWpwButterfly(on: root)
        addWpwStone(on: root)
        addWpwSoil(on: root)
        addWpwCloth(on: root)
        addWpwBase(on: root)
        addWpwShadow(on: root)
        polishSoftRedRaspberrySlimeCrestMaterials(on: root)
    }

    private static func addWpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedRaspberrySlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpwStems(on root: SCNNode) {
        if root.childNode(withName: "htWpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedRaspberrySlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedRaspberrySlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWpwBees(on root: SCNNode) {
        if root.childNode(withName: "htWpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedRaspberrySlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpwDew(on root: SCNNode) {
        if root.childNode(withName: "htWpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedRaspberrySlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedRaspberrySlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedRaspberrySlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpwStone(on root: SCNNode) {
        if root.childNode(withName: "htWpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedRaspberrySlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRedRaspberrySlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRedRaspberrySlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpwBase(on root: SCNNode) {
        if root.childNode(withName: "htWpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRedRaspberrySlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRedRaspberrySlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedRaspberrySlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
