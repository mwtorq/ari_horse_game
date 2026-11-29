import SceneKit
import UIKit

/// Soft HT ClematisSpiral accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesClematisSpiralLook3D {

    static func applyAll(on root: SCNNode) {
        addCleBlooms(on: root)
        addCleStems(on: root)
        addCleLeaves(on: root)
        addCleBees(on: root)
        addCleDew(on: root)
        addCleGrass(on: root)
        addCleButterfly(on: root)
        addCleStone(on: root)
        addCleSoil(on: root)
        addCleCloth(on: root)
        addCleBase(on: root)
        addCleShadow(on: root)
        polishClematisSpiralMaterials(on: root)
    }

    private static func addCleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.clematisSpiralBloom(index: i)
            b.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.28, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCleStems(on root: SCNNode) {
        if root.childNode(withName: "htCleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.clematisSpiralStem(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.14, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.clematisSpiralLeaf(index: i)
            l.position = SCNVector3(p.x + 1.15 + Float(i) * 0.12, 0.1, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCleBees(on root: SCNNode) {
        if root.childNode(withName: "htCleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.clematisSpiralBee(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i) * 0.12, 0.42, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCleDew(on root: SCNNode) {
        if root.childNode(withName: "htCleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.clematisSpiralDew(index: i)
            d.position = SCNVector3(p.x + 1.25 + Float(i) * 0.08, 0.22, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCleGrass(on root: SCNNode) {
        if root.childNode(withName: "htCleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.clematisSpiralGrass(index: i)
            g.position = SCNVector3(p.x + 1.0999999999999999 + Float(i) * 0.1, 0.1, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.clematisSpiralButterfly(index: i)
            b.position = SCNVector3(p.x + 1.3499999999999999 + Float(i) * 0.2, 0.48, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCleStone(on root: SCNNode) {
        if root.childNode(withName: "htCleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.clematisSpiralStone(index: i)
            s.position = SCNVector3(p.x + 1.05 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCleSoil(on root: SCNNode) {
        if root.childNode(withName: "htCleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.clematisSpiralSoil()
        s.position = SCNVector3(p.x + 1.3499999999999999, 0.03, p.z + 0.65)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCleCloth(on root: SCNNode) {
        if root.childNode(withName: "htCleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.clematisSpiralCloth()
        c.position = SCNVector3(p.x + 1.3499999999999999, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCleBase(on root: SCNNode) {
        if root.childNode(withName: "htCleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.clematisSpiralBase()
        b.position = SCNVector3(p.x + 1.3499999999999999, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCleShadow(on root: SCNNode) {
        if root.childNode(withName: "htCleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCleShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.clematisSpiralShadow()
        sh.position = SCNVector3(p.x + 1.3499999999999999, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishClematisSpiralMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
