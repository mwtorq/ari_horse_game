import SceneKit
import UIKit

/// Soft HT SoftDiscHarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiscHarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZZBlooms(on: root)
        addBZZStems(on: root)
        addBZZLeaves(on: root)
        addBZZBees(on: root)
        addBZZDew(on: root)
        addBZZGrass(on: root)
        addBZZButterfly(on: root)
        addBZZStone(on: root)
        addBZZSoil(on: root)
        addBZZCloth(on: root)
        addBZZBase(on: root)
        addBZZShadow(on: root)
        polishSoftDiscHarrowMossCrestMaterials(on: root)
    }

    private static func addBZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiscHarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZZStems(on root: SCNNode) {
        if root.childNode(withName: "htBZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiscHarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiscHarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZZBees(on root: SCNNode) {
        if root.childNode(withName: "htBZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiscHarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZZDew(on root: SCNNode) {
        if root.childNode(withName: "htBZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiscHarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiscHarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiscHarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZZStone(on root: SCNNode) {
        if root.childNode(withName: "htBZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiscHarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiscHarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiscHarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZZBase(on root: SCNNode) {
        if root.childNode(withName: "htBZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiscHarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiscHarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiscHarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
