import SceneKit
import UIKit

/// Soft HT SoftPotholePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotholePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPthBlooms(on: root)
        addPthStems(on: root)
        addPthLeaves(on: root)
        addPthBees(on: root)
        addPthDew(on: root)
        addPthGrass(on: root)
        addPthButterfly(on: root)
        addPthStone(on: root)
        addPthSoil(on: root)
        addPthCloth(on: root)
        addPthBase(on: root)
        addPthShadow(on: root)
        polishSoftPotholePrairieCrestMaterials(on: root)
    }

    private static func addPthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotholePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPthStems(on root: SCNNode) {
        if root.childNode(withName: "htPthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotholePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotholePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPthBees(on root: SCNNode) {
        if root.childNode(withName: "htPthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotholePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPthDew(on root: SCNNode) {
        if root.childNode(withName: "htPthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotholePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPthGrass(on root: SCNNode) {
        if root.childNode(withName: "htPthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotholePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotholePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPthStone(on root: SCNNode) {
        if root.childNode(withName: "htPthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotholePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPthSoil(on root: SCNNode) {
        if root.childNode(withName: "htPthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPotholePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPthCloth(on root: SCNNode) {
        if root.childNode(withName: "htPthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPotholePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPthBase(on root: SCNNode) {
        if root.childNode(withName: "htPthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPotholePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPthShadow(on root: SCNNode) {
        if root.childNode(withName: "htPthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPthShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPotholePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotholePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
