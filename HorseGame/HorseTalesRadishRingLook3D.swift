import SceneKit
import UIKit

/// Soft HT RadishRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRadishRingLook3D {

    static func applyAll(on root: SCNNode) {
        addRadBlooms(on: root)
        addRadStems(on: root)
        addRadLeaves(on: root)
        addRadBees(on: root)
        addRadDew(on: root)
        addRadGrass(on: root)
        addRadButterfly(on: root)
        addRadStone(on: root)
        addRadSoil(on: root)
        addRadCloth(on: root)
        addRadBase(on: root)
        addRadShadow(on: root)
        polishRadishRingMaterials(on: root)
    }

    private static func addRadBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRadBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.radishRingBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.1, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRadStems(on root: SCNNode) {
        if root.childNode(withName: "htRadStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.radishRingStem(index: i)
            s.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.05, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRadLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRadLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.radishRingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.08, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRadBees(on root: SCNNode) {
        if root.childNode(withName: "htRadBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.radishRingBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.22, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRadDew(on root: SCNNode) {
        if root.childNode(withName: "htRadDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.radishRingDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.08, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRadGrass(on root: SCNNode) {
        if root.childNode(withName: "htRadGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.radishRingGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.1, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRadButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRadButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.radishRingButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.28, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRadStone(on root: SCNNode) {
        if root.childNode(withName: "htRadStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.radishRingStone(index: i)
            s.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRadSoil(on root: SCNNode) {
        if root.childNode(withName: "htRadSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.radishRingSoil()
        s.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addRadCloth(on root: SCNNode) {
        if root.childNode(withName: "htRadCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.radishRingCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRadBase(on root: SCNNode) {
        if root.childNode(withName: "htRadBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.radishRingBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRadShadow(on root: SCNNode) {
        if root.childNode(withName: "htRadShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRadShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.radishRingShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRadishRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
