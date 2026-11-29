import SceneKit
import UIKit

/// Soft HT KiwiTrellis accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesKiwiTrellisLook3D {

    static func applyAll(on root: SCNNode) {
        addKiwBlooms(on: root)
        addKiwStems(on: root)
        addKiwLeaves(on: root)
        addKiwBees(on: root)
        addKiwDew(on: root)
        addKiwGrass(on: root)
        addKiwButterfly(on: root)
        addKiwStone(on: root)
        addKiwSoil(on: root)
        addKiwCloth(on: root)
        addKiwBase(on: root)
        addKiwShadow(on: root)
        polishKiwiTrellisMaterials(on: root)
    }

    private static func addKiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.kiwiTrellisBloom(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.32, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiwStems(on root: SCNNode) {
        if root.childNode(withName: "htKiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.kiwiTrellisStem(index: i)
            s.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.16, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addKiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.kiwiTrellisLeaf(index: i)
            l.position = SCNVector3(p.x + -1.05 + Float(i) * 0.12, 0.1, p.z + 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKiwBees(on root: SCNNode) {
        if root.childNode(withName: "htKiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.kiwiTrellisBee(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i) * 0.12, 0.47, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiwDew(on root: SCNNode) {
        if root.childNode(withName: "htKiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.kiwiTrellisDew(index: i)
            d.position = SCNVector3(p.x + -0.95 + Float(i) * 0.08, 0.3, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.kiwiTrellisGrass(index: i)
            g.position = SCNVector3(p.x + -1.1 + Float(i) * 0.1, 0.1, p.z + 0.19999999999999998)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.kiwiTrellisButterfly(index: i)
            b.position = SCNVector3(p.x + -0.85 + Float(i) * 0.2, 0.52, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiwStone(on root: SCNNode) {
        if root.childNode(withName: "htKiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.kiwiTrellisStone(index: i)
            s.position = SCNVector3(p.x + -1.15 + Float(i) * 0.18, 0.05, p.z + 0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addKiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.kiwiTrellisSoil()
        s.position = SCNVector3(p.x + -0.85, 0.03, p.z + 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addKiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.kiwiTrellisCloth()
        c.position = SCNVector3(p.x + -0.85, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addKiwBase(on root: SCNNode) {
        if root.childNode(withName: "htKiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.kiwiTrellisBase()
        b.position = SCNVector3(p.x + -0.85, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addKiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.kiwiTrellisShadow()
        sh.position = SCNVector3(p.x + -0.85, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishKiwiTrellisMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
