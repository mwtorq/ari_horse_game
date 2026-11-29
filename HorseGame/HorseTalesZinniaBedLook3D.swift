import SceneKit
import UIKit

/// Soft HT ZinniaBed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesZinniaBedLook3D {

    static func applyAll(on root: SCNNode) {
        addZinBlooms(on: root)
        addZinStems(on: root)
        addZinLeaves(on: root)
        addZinBees(on: root)
        addZinDew(on: root)
        addZinGrass(on: root)
        addZinButterfly(on: root)
        addZinStone(on: root)
        addZinSoil(on: root)
        addZinCloth(on: root)
        addZinBase(on: root)
        addZinShadow(on: root)
        polishZinniaBedMaterials(on: root)
    }

    private static func addZinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.zinniaBedBloom(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZinStems(on root: SCNNode) {
        if root.childNode(withName: "htZinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.zinniaBedStem(index: i)
            s.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addZinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.zinniaBedLeaf(index: i)
            l.position = SCNVector3(p.x + -1.05 + Float(i) * 0.12, 0.08, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZinBees(on root: SCNNode) {
        if root.childNode(withName: "htZinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.zinniaBedBee(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i) * 0.12, 0.35, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZinDew(on root: SCNNode) {
        if root.childNode(withName: "htZinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.zinniaBedDew(index: i)
            d.position = SCNVector3(p.x + -0.95 + Float(i) * 0.08, 0.18, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZinGrass(on root: SCNNode) {
        if root.childNode(withName: "htZinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.zinniaBedGrass(index: i)
            g.position = SCNVector3(p.x + -1.1 + Float(i) * 0.1, 0.1, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.zinniaBedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.85 + Float(i) * 0.2, 0.4, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZinStone(on root: SCNNode) {
        if root.childNode(withName: "htZinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.zinniaBedStone(index: i)
            s.position = SCNVector3(p.x + -1.15 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addZinSoil(on root: SCNNode) {
        if root.childNode(withName: "htZinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.zinniaBedSoil()
        s.position = SCNVector3(p.x + -0.85, 0.03, p.z + 0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addZinCloth(on root: SCNNode) {
        if root.childNode(withName: "htZinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.zinniaBedCloth()
        c.position = SCNVector3(p.x + -0.85, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addZinBase(on root: SCNNode) {
        if root.childNode(withName: "htZinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.zinniaBedBase()
        b.position = SCNVector3(p.x + -0.85, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addZinShadow(on root: SCNNode) {
        if root.childNode(withName: "htZinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZinShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.zinniaBedShadow()
        sh.position = SCNVector3(p.x + -0.85, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishZinniaBedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
