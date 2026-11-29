import SceneKit
import UIKit

/// Soft HT OnionBraids accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOnionBraidsLook3D {

    static func applyAll(on root: SCNNode) {
        addOniBlooms(on: root)
        addOniStems(on: root)
        addOniLeaves(on: root)
        addOniBees(on: root)
        addOniDew(on: root)
        addOniGrass(on: root)
        addOniButterfly(on: root)
        addOniStone(on: root)
        addOniSoil(on: root)
        addOniCloth(on: root)
        addOniBase(on: root)
        addOniShadow(on: root)
        polishOnionBraidsMaterials(on: root)
    }

    private static func addOniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.onionBraidsBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.25, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOniStems(on root: SCNNode) {
        if root.childNode(withName: "htOniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let s = GeometryKit3D.onionBraidsStem(index: i)
            s.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.125, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addOniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.onionBraidsLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.08, p.z + 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOniBees(on root: SCNNode) {
        if root.childNode(withName: "htOniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.onionBraidsBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.37, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOniDew(on root: SCNNode) {
        if root.childNode(withName: "htOniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.onionBraidsDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.23, p.z + 0.9500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOniGrass(on root: SCNNode) {
        if root.childNode(withName: "htOniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.onionBraidsGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.8)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.onionBraidsButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.43, p.z + 1.05)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOniStone(on root: SCNNode) {
        if root.childNode(withName: "htOniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.onionBraidsStone(index: i)
            s.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 1.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addOniSoil(on root: SCNNode) {
        if root.childNode(withName: "htOniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniSoil"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.onionBraidsSoil()
        s.position = SCNVector3(p.x + -0.35, 0.03, p.z + 0.9500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addOniCloth(on root: SCNNode) {
        if root.childNode(withName: "htOniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.onionBraidsCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 0.9500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addOniBase(on root: SCNNode) {
        if root.childNode(withName: "htOniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.onionBraidsBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 0.9500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addOniShadow(on root: SCNNode) {
        if root.childNode(withName: "htOniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOniShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.onionBraidsShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 0.9500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishOnionBraidsMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
