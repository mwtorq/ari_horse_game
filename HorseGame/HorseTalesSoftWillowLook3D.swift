import SceneKit
import UIKit

/// Soft HT SoftWillow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWillowLook3D {

    static func applyAll(on root: SCNNode) {
        addSwlBlooms(on: root)
        addSwlStems(on: root)
        addSwlLeaves(on: root)
        addSwlBees(on: root)
        addSwlDew(on: root)
        addSwlGrass(on: root)
        addSwlButterfly(on: root)
        addSwlStone(on: root)
        addSwlSoil(on: root)
        addSwlCloth(on: root)
        addSwlBase(on: root)
        addSwlShadow(on: root)
        polishSoftWillowMaterials(on: root)
    }

    private static func addSwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWillowBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.35, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwlStems(on root: SCNNode) {
        if root.childNode(withName: "htSwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWillowStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.18, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWillowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.38, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwlBees(on root: SCNNode) {
        if root.childNode(withName: "htSwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWillowBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.45, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwlDew(on root: SCNNode) {
        if root.childNode(withName: "htSwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWillowDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.19, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWillowGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.37, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWillowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.51, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwlStone(on root: SCNNode) {
        if root.childNode(withName: "htSwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWillowStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.softWillowSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.softWillowCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSwlBase(on root: SCNNode) {
        if root.childNode(withName: "htSwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.softWillowBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwlShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.softWillowShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftWillowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
