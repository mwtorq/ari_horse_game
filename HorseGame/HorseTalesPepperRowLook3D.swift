import SceneKit
import UIKit

/// Soft HT PepperRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPepperRowLook3D {

    static func applyAll(on root: SCNNode) {
        addPepBlooms(on: root)
        addPepStems(on: root)
        addPepLeaves(on: root)
        addPepBees(on: root)
        addPepDew(on: root)
        addPepGrass(on: root)
        addPepButterfly(on: root)
        addPepStone(on: root)
        addPepSoil(on: root)
        addPepCloth(on: root)
        addPepBase(on: root)
        addPepShadow(on: root)
        polishPepperRowMaterials(on: root)
    }

    private static func addPepBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPepBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.pepperRowBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.22, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPepStems(on root: SCNNode) {
        if root.childNode(withName: "htPepStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.pepperRowStem(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.11, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPepLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPepLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.pepperRowLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.08, p.z + -0.8500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPepBees(on root: SCNNode) {
        if root.childNode(withName: "htPepBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.pepperRowBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.33999999999999997, p.z + -0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPepDew(on root: SCNNode) {
        if root.childNode(withName: "htPepDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.pepperRowDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.08, 0.2, p.z + -0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPepGrass(on root: SCNNode) {
        if root.childNode(withName: "htPepGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.pepperRowGrass(index: i)
            g.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.1, 0.1, p.z + -0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPepButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPepButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.pepperRowButterfly(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.2, 0.4, p.z + -0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPepStone(on root: SCNNode) {
        if root.childNode(withName: "htPepStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.pepperRowStone(index: i)
            s.position = SCNVector3(p.x + 0.15 + Float(i) * 0.18, 0.05, p.z + -0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPepSoil(on root: SCNNode) {
        if root.childNode(withName: "htPepSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.pepperRowSoil()
        s.position = SCNVector3(p.x + 0.44999999999999996, 0.03, p.z + -0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPepCloth(on root: SCNNode) {
        if root.childNode(withName: "htPepCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.pepperRowCloth()
        c.position = SCNVector3(p.x + 0.44999999999999996, 0.04, p.z + -0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPepBase(on root: SCNNode) {
        if root.childNode(withName: "htPepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.pepperRowBase()
        b.position = SCNVector3(p.x + 0.44999999999999996, 0.01, p.z + -0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPepShadow(on root: SCNNode) {
        if root.childNode(withName: "htPepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPepShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.pepperRowShadow()
        sh.position = SCNVector3(p.x + 0.44999999999999996, 0.005, p.z + -0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPepperRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
