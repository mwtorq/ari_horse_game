import SceneKit
import UIKit

/// Soft HT BlueberryRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlueberryRowLook3D {

    static func applyAll(on root: SCNNode) {
        addBluBlooms(on: root)
        addBluStems(on: root)
        addBluLeaves(on: root)
        addBluBees(on: root)
        addBluDew(on: root)
        addBluGrass(on: root)
        addBluButterfly(on: root)
        addBluStone(on: root)
        addBluSoil(on: root)
        addBluCloth(on: root)
        addBluBase(on: root)
        addBluShadow(on: root)
        polishBlueberryRowMaterials(on: root)
    }

    private static func addBluBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBluBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.blueberryRowBloom(index: i)
            b.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.3, p.z + -0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBluStems(on root: SCNNode) {
        if root.childNode(withName: "htBluStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.blueberryRowStem(index: i)
            s.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.15, p.z + -0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBluLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBluLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.blueberryRowLeaf(index: i)
            l.position = SCNVector3(p.x + 0.15000000000000002 + Float(i) * 0.12, 0.08, p.z + -0.9500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBluBees(on root: SCNNode) {
        if root.childNode(withName: "htBluBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.blueberryRowBee(index: i)
            b.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.12, 0.42, p.z + -0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBluDew(on root: SCNNode) {
        if root.childNode(withName: "htBluDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.blueberryRowDew(index: i)
            d.position = SCNVector3(p.x + 0.25 + Float(i) * 0.08, 0.27999999999999997, p.z + -0.85)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBluGrass(on root: SCNNode) {
        if root.childNode(withName: "htBluGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.blueberryRowGrass(index: i)
            g.position = SCNVector3(p.x + 0.1 + Float(i) * 0.1, 0.1, p.z + -1.0)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBluButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBluButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.blueberryRowButterfly(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i) * 0.2, 0.48, p.z + -0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBluStone(on root: SCNNode) {
        if root.childNode(withName: "htBluStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.blueberryRowStone(index: i)
            s.position = SCNVector3(p.x + 0.05000000000000002 + Float(i) * 0.18, 0.05, p.z + -0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBluSoil(on root: SCNNode) {
        if root.childNode(withName: "htBluSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.blueberryRowSoil()
        s.position = SCNVector3(p.x + 0.35, 0.03, p.z + -0.85)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBluCloth(on root: SCNNode) {
        if root.childNode(withName: "htBluCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.blueberryRowCloth()
        c.position = SCNVector3(p.x + 0.35, 0.04, p.z + -0.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBluBase(on root: SCNNode) {
        if root.childNode(withName: "htBluBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.blueberryRowBase()
        b.position = SCNVector3(p.x + 0.35, 0.01, p.z + -0.85)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBluShadow(on root: SCNNode) {
        if root.childNode(withName: "htBluShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBluShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.blueberryRowShadow()
        sh.position = SCNVector3(p.x + 0.35, 0.005, p.z + -0.85)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBlueberryRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
