import SceneKit
import UIKit

/// Soft HT CrabappleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCrabappleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCraBlooms(on: root)
        addCraStems(on: root)
        addCraLeaves(on: root)
        addCraBees(on: root)
        addCraDew(on: root)
        addCraGrass(on: root)
        addCraButterfly(on: root)
        addCraStone(on: root)
        addCraSoil(on: root)
        addCraCloth(on: root)
        addCraBase(on: root)
        addCraShadow(on: root)
        polishCrabappleBloomMaterials(on: root)
    }

    private static func addCraBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCraBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.crabappleBloomBloom(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i % 4) * 0.12, 0.22, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCraStems(on root: SCNNode) {
        if root.childNode(withName: "htCraStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.crabappleBloomStem(index: i)
            s.position = SCNVector3(p.x + 1.3 + Float(i % 4) * 0.12, 0.1, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCraLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCraLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.crabappleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + 1.25 + Float(i) * 0.12, 0.08, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCraBees(on root: SCNNode) {
        if root.childNode(withName: "htCraBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.crabappleBloomBee(index: i)
            b.position = SCNVector3(p.x + 1.4000000000000001 + Float(i) * 0.12, 0.36, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCraDew(on root: SCNNode) {
        if root.childNode(withName: "htCraDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.crabappleBloomDew(index: i)
            d.position = SCNVector3(p.x + 1.35 + Float(i) * 0.08, 0.18, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCraGrass(on root: SCNNode) {
        if root.childNode(withName: "htCraGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.crabappleBloomGrass(index: i)
            g.position = SCNVector3(p.x + 1.2 + Float(i) * 0.1, 0.1, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCraButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCraButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.crabappleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + 1.45 + Float(i) * 0.2, 0.42, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCraStone(on root: SCNNode) {
        if root.childNode(withName: "htCraStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.crabappleBloomStone(index: i)
            s.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCraSoil(on root: SCNNode) {
        if root.childNode(withName: "htCraSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.crabappleBloomSoil()
        s.position = SCNVector3(p.x + 1.45, 0.03, p.z + -0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCraCloth(on root: SCNNode) {
        if root.childNode(withName: "htCraCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.crabappleBloomCloth()
        c.position = SCNVector3(p.x + 1.45, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCraBase(on root: SCNNode) {
        if root.childNode(withName: "htCraBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.crabappleBloomBase()
        b.position = SCNVector3(p.x + 1.45, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCraShadow(on root: SCNNode) {
        if root.childNode(withName: "htCraShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCraShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.crabappleBloomShadow()
        sh.position = SCNVector3(p.x + 1.45, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCrabappleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
