import SceneKit
import UIKit

/// Soft HT BluebellDrift accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBluebellDriftLook3D {

    static func applyAll(on root: SCNNode) {
        addBbdBlooms(on: root)
        addBbdStems(on: root)
        addBbdLeaves(on: root)
        addBbdBees(on: root)
        addBbdDew(on: root)
        addBbdGrass(on: root)
        addBbdButterfly(on: root)
        addBbdStone(on: root)
        addBbdSoil(on: root)
        addBbdCloth(on: root)
        addBbdBase(on: root)
        addBbdShadow(on: root)
        polishBluebellDriftMaterials(on: root)
    }

    private static func addBbdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.bluebellDriftBloom(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.14, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbdStems(on root: SCNNode) {
        if root.childNode(withName: "htBbdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.bluebellDriftStem(index: i)
            st.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.07, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.bluebellDriftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.17, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbdBees(on root: SCNNode) {
        if root.childNode(withName: "htBbdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.bluebellDriftBee(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.12, 0.24, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbdDew(on root: SCNNode) {
        if root.childNode(withName: "htBbdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.bluebellDriftDew(index: i)
            d.position = SCNVector3(p.x + -0.2 + Float(i) * 0.08, 0.08, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbdGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.bluebellDriftGrass(index: i)
            g.position = SCNVector3(p.x + -0.35 + Float(i) * 0.1, 0.16, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.bluebellDriftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.1 + Float(i) * 0.2, 0.3, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbdStone(on root: SCNNode) {
        if root.childNode(withName: "htBbdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.bluebellDriftStone(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbdSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.bluebellDriftSoil()
        so.position = SCNVector3(p.x + -0.1, 0.03, p.z + 0.65)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBbdCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.bluebellDriftCloth()
        c.position = SCNVector3(p.x + -0.1, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBbdBase(on root: SCNNode) {
        if root.childNode(withName: "htBbdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.bluebellDriftBase()
        b.position = SCNVector3(p.x + -0.1, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBbdShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbdShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.bluebellDriftShadow()
        sh.position = SCNVector3(p.x + -0.1, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBluebellDriftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
