import SceneKit
import UIKit

/// Soft HT BluebellRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBluebellRingLook3D {

    static func applyAll(on root: SCNNode) {
        addBbrBlooms(on: root)
        addBbrStems(on: root)
        addBbrLeaves(on: root)
        addBbrBees(on: root)
        addBbrDew(on: root)
        addBbrGrass(on: root)
        addBbrButterfly(on: root)
        addBbrStone(on: root)
        addBbrSoil(on: root)
        addBbrCloth(on: root)
        addBbrBase(on: root)
        addBbrShadow(on: root)
        polishBluebellRingMaterials(on: root)
    }

    private static func addBbrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.bluebellRingBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.14, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbrStems(on root: SCNNode) {
        if root.childNode(withName: "htBbrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.bluebellRingStem(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.07, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.bluebellRingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.17, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbrBees(on root: SCNNode) {
        if root.childNode(withName: "htBbrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.bluebellRingBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.24, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbrDew(on root: SCNNode) {
        if root.childNode(withName: "htBbrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.bluebellRingDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.08, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbrGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.bluebellRingGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.16, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.bluebellRingButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.3, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbrStone(on root: SCNNode) {
        if root.childNode(withName: "htBbrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.bluebellRingStone(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbrSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.bluebellRingSoil()
        so.position = SCNVector3(p.x + 0.55, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBbrCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.bluebellRingCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBbrBase(on root: SCNNode) {
        if root.childNode(withName: "htBbrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.bluebellRingBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBbrShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbrShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.bluebellRingShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBluebellRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
