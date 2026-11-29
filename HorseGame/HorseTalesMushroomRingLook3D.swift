import SceneKit
import UIKit

/// Soft HT MushroomRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMushroomRingLook3D {

    static func applyAll(on root: SCNNode) {
        addMusBlooms(on: root)
        addMusStems(on: root)
        addMusLeaves(on: root)
        addMusBees(on: root)
        addMusDew(on: root)
        addMusGrass(on: root)
        addMusButterfly(on: root)
        addMusStone(on: root)
        addMusSoil(on: root)
        addMusCloth(on: root)
        addMusBase(on: root)
        addMusShadow(on: root)
        polishMushroomRingMaterials(on: root)
    }

    private static func addMusBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMusBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.mushroomRingBloom(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.1, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMusStems(on root: SCNNode) {
        if root.childNode(withName: "htMusStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.mushroomRingStem(index: i)
            s.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.05, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMusLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMusLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.mushroomRingLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.08, p.z + -0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMusBees(on root: SCNNode) {
        if root.childNode(withName: "htMusBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mushroomRingBee(index: i)
            b.position = SCNVector3(p.x + 1.2000000000000002 + Float(i) * 0.12, 0.22, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMusDew(on root: SCNNode) {
        if root.childNode(withName: "htMusDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mushroomRingDew(index: i)
            d.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.08, 0.08, p.z + -0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMusGrass(on root: SCNNode) {
        if root.childNode(withName: "htMusGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.mushroomRingGrass(index: i)
            g.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.1, p.z + -0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMusButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMusButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.mushroomRingButterfly(index: i)
            b.position = SCNVector3(p.x + 1.25 + Float(i) * 0.2, 0.28, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMusStone(on root: SCNNode) {
        if root.childNode(withName: "htMusStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.mushroomRingStone(index: i)
            s.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + -0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMusSoil(on root: SCNNode) {
        if root.childNode(withName: "htMusSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.mushroomRingSoil()
        s.position = SCNVector3(p.x + 1.25, 0.03, p.z + -0.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMusCloth(on root: SCNNode) {
        if root.childNode(withName: "htMusCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mushroomRingCloth()
        c.position = SCNVector3(p.x + 1.25, 0.04, p.z + -0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMusBase(on root: SCNNode) {
        if root.childNode(withName: "htMusBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mushroomRingBase()
        b.position = SCNVector3(p.x + 1.25, 0.01, p.z + -0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMusShadow(on root: SCNNode) {
        if root.childNode(withName: "htMusShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMusShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mushroomRingShadow()
        sh.position = SCNVector3(p.x + 1.25, 0.005, p.z + -0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMushroomRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
