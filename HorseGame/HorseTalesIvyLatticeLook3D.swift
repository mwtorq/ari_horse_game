import SceneKit
import UIKit

/// Soft HT IvyLattice accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIvyLatticeLook3D {

    static func applyAll(on root: SCNNode) {
        addIvyBlooms(on: root)
        addIvyStems(on: root)
        addIvyLeaves(on: root)
        addIvyBees(on: root)
        addIvyDew(on: root)
        addIvyGrass(on: root)
        addIvyButterfly(on: root)
        addIvyStone(on: root)
        addIvySoil(on: root)
        addIvyCloth(on: root)
        addIvyBase(on: root)
        addIvyShadow(on: root)
        polishIvyLatticeMaterials(on: root)
    }

    private static func addIvyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIvyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.ivyLatticeBloom(index: i)
            b.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.3, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvyStems(on root: SCNNode) {
        if root.childNode(withName: "htIvyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.ivyLatticeStem(index: i)
            s.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.15, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addIvyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIvyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.ivyLatticeLeaf(index: i)
            l.position = SCNVector3(p.x + -1.25 + Float(i) * 0.12, 0.1, p.z + -0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIvyBees(on root: SCNNode) {
        if root.childNode(withName: "htIvyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.ivyLatticeBee(index: i)
            b.position = SCNVector3(p.x + -1.0999999999999999 + Float(i) * 0.12, 0.45, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvyDew(on root: SCNNode) {
        if root.childNode(withName: "htIvyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.ivyLatticeDew(index: i)
            d.position = SCNVector3(p.x + -1.15 + Float(i) * 0.08, 0.24, p.z + -0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIvyGrass(on root: SCNNode) {
        if root.childNode(withName: "htIvyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.ivyLatticeGrass(index: i)
            g.position = SCNVector3(p.x + -1.3 + Float(i) * 0.1, 0.1, p.z + -0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIvyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIvyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.ivyLatticeButterfly(index: i)
            b.position = SCNVector3(p.x + -1.05 + Float(i) * 0.2, 0.5, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvyStone(on root: SCNNode) {
        if root.childNode(withName: "htIvyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.ivyLatticeStone(index: i)
            s.position = SCNVector3(p.x + -1.3499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addIvySoil(on root: SCNNode) {
        if root.childNode(withName: "htIvySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvySoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.ivyLatticeSoil()
        s.position = SCNVector3(p.x + -1.05, 0.03, p.z + -0.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addIvyCloth(on root: SCNNode) {
        if root.childNode(withName: "htIvyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.ivyLatticeCloth()
        c.position = SCNVector3(p.x + -1.05, 0.04, p.z + -0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIvyBase(on root: SCNNode) {
        if root.childNode(withName: "htIvyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.ivyLatticeBase()
        b.position = SCNVector3(p.x + -1.05, 0.01, p.z + -0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIvyShadow(on root: SCNNode) {
        if root.childNode(withName: "htIvyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.ivyLatticeShadow()
        sh.position = SCNVector3(p.x + -1.05, 0.005, p.z + -0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIvyLatticeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
