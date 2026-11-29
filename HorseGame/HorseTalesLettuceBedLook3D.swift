import SceneKit
import UIKit

/// Soft HT LettuceBed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLettuceBedLook3D {

    static func applyAll(on root: SCNNode) {
        addLetBlooms(on: root)
        addLetStems(on: root)
        addLetLeaves(on: root)
        addLetBees(on: root)
        addLetDew(on: root)
        addLetGrass(on: root)
        addLetButterfly(on: root)
        addLetStone(on: root)
        addLetSoil(on: root)
        addLetCloth(on: root)
        addLetBase(on: root)
        addLetShadow(on: root)
        polishLettuceBedMaterials(on: root)
    }

    private static func addLetBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLetBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.lettuceBedBloom(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.1, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLetStems(on root: SCNNode) {
        if root.childNode(withName: "htLetStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.lettuceBedStem(index: i)
            s.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.05, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLetLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLetLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.lettuceBedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.8500000000000001 + Float(i) * 0.12, 0.08, p.z + 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLetBees(on root: SCNNode) {
        if root.childNode(withName: "htLetBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.lettuceBedBee(index: i)
            b.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.12, 0.22, p.z + 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLetDew(on root: SCNNode) {
        if root.childNode(withName: "htLetDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.lettuceBedDew(index: i)
            d.position = SCNVector3(p.x + -0.75 + Float(i) * 0.08, 0.08, p.z + 1.05)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLetGrass(on root: SCNNode) {
        if root.childNode(withName: "htLetGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.lettuceBedGrass(index: i)
            g.position = SCNVector3(p.x + -0.9 + Float(i) * 0.1, 0.1, p.z + 0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLetButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLetButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.lettuceBedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.65 + Float(i) * 0.2, 0.28, p.z + 1.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLetStone(on root: SCNNode) {
        if root.childNode(withName: "htLetStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.lettuceBedStone(index: i)
            s.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + 1.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLetSoil(on root: SCNNode) {
        if root.childNode(withName: "htLetSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.lettuceBedSoil()
        s.position = SCNVector3(p.x + -0.65, 0.03, p.z + 1.05)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addLetCloth(on root: SCNNode) {
        if root.childNode(withName: "htLetCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.lettuceBedCloth()
        c.position = SCNVector3(p.x + -0.65, 0.04, p.z + 1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLetBase(on root: SCNNode) {
        if root.childNode(withName: "htLetBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.lettuceBedBase()
        b.position = SCNVector3(p.x + -0.65, 0.01, p.z + 1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLetShadow(on root: SCNNode) {
        if root.childNode(withName: "htLetShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.lettuceBedShadow()
        sh.position = SCNVector3(p.x + -0.65, 0.005, p.z + 1.05)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLettuceBedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
