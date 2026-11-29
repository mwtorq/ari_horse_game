import SceneKit
import UIKit

/// Soft HT SoftBarberry accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarberryLook3D {

    static func applyAll(on root: SCNNode) {
        addSbrBlooms(on: root)
        addSbrStems(on: root)
        addSbrLeaves(on: root)
        addSbrBees(on: root)
        addSbrDew(on: root)
        addSbrGrass(on: root)
        addSbrButterfly(on: root)
        addSbrStone(on: root)
        addSbrSoil(on: root)
        addSbrCloth(on: root)
        addSbrBase(on: root)
        addSbrShadow(on: root)
        polishSoftBarberryMaterials(on: root)
    }

    private static func addSbrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarberryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbrStems(on root: SCNNode) {
        if root.childNode(withName: "htSbrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarberryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarberryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbrBees(on root: SCNNode) {
        if root.childNode(withName: "htSbrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarberryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbrDew(on root: SCNNode) {
        if root.childNode(withName: "htSbrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarberryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarberryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarberryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbrStone(on root: SCNNode) {
        if root.childNode(withName: "htSbrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarberryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarberrySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarberryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbrBase(on root: SCNNode) {
        if root.childNode(withName: "htSbrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarberryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbrShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarberryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarberryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
