import SceneKit
import UIKit

/// Soft HT CarrotPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCarrotPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addCarBlooms(on: root)
        addCarStems(on: root)
        addCarLeaves(on: root)
        addCarBees(on: root)
        addCarDew(on: root)
        addCarGrass(on: root)
        addCarButterfly(on: root)
        addCarStone(on: root)
        addCarSoil(on: root)
        addCarCloth(on: root)
        addCarBase(on: root)
        addCarShadow(on: root)
        polishCarrotPatchMaterials(on: root)
    }

    private static func addCarBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCarBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.carrotPatchBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCarStems(on root: SCNNode) {
        if root.childNode(withName: "htCarStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.carrotPatchStem(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.06, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCarLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCarLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.carrotPatchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.08, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCarBees(on root: SCNNode) {
        if root.childNode(withName: "htCarBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.carrotPatchBee(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i) * 0.12, 0.24, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCarDew(on root: SCNNode) {
        if root.childNode(withName: "htCarDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.carrotPatchDew(index: i)
            d.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.09999999999999999, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCarGrass(on root: SCNNode) {
        if root.childNode(withName: "htCarGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.carrotPatchGrass(index: i)
            g.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.1, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCarButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCarButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.carrotPatchButterfly(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.2, 0.3, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCarStone(on root: SCNNode) {
        if root.childNode(withName: "htCarStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.carrotPatchStone(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCarSoil(on root: SCNNode) {
        if root.childNode(withName: "htCarSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.carrotPatchSoil()
        s.position = SCNVector3(p.x + 1.15, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCarCloth(on root: SCNNode) {
        if root.childNode(withName: "htCarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.carrotPatchCloth()
        c.position = SCNVector3(p.x + 1.15, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCarBase(on root: SCNNode) {
        if root.childNode(withName: "htCarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.carrotPatchBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCarShadow(on root: SCNNode) {
        if root.childNode(withName: "htCarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.carrotPatchShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCarrotPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
