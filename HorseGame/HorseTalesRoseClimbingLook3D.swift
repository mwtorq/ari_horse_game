import SceneKit
import UIKit

/// Soft HT RoseClimbing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRoseClimbingLook3D {

    static func applyAll(on root: SCNNode) {
        addRosBlooms(on: root)
        addRosStems(on: root)
        addRosLeaves(on: root)
        addRosBees(on: root)
        addRosDew(on: root)
        addRosGrass(on: root)
        addRosButterfly(on: root)
        addRosStone(on: root)
        addRosSoil(on: root)
        addRosCloth(on: root)
        addRosBase(on: root)
        addRosShadow(on: root)
        polishRoseClimbingMaterials(on: root)
    }

    private static func addRosBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRosBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.roseClimbingBloom(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.3, p.z + -1.0 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRosStems(on root: SCNNode) {
        if root.childNode(withName: "htRosStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.roseClimbingStem(index: i)
            s.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.15, p.z + -1.0 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRosLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRosLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.roseClimbingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.1, p.z + -1.05)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRosBees(on root: SCNNode) {
        if root.childNode(withName: "htRosBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.roseClimbingBee(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.12, 0.45, p.z + -0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRosDew(on root: SCNNode) {
        if root.childNode(withName: "htRosDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.roseClimbingDew(index: i)
            d.position = SCNVector3(p.x + 0.8500000000000001 + Float(i) * 0.08, 0.24, p.z + -0.95)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRosGrass(on root: SCNNode) {
        if root.childNode(withName: "htRosGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.roseClimbingGrass(index: i)
            g.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.1, 0.1, p.z + -1.1)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRosButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRosButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.roseClimbingButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.2, 0.5, p.z + -0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRosStone(on root: SCNNode) {
        if root.childNode(withName: "htRosStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.roseClimbingStone(index: i)
            s.position = SCNVector3(p.x + 0.65 + Float(i) * 0.18, 0.05, p.z + -0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRosSoil(on root: SCNNode) {
        if root.childNode(withName: "htRosSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.roseClimbingSoil()
        s.position = SCNVector3(p.x + 0.9500000000000001, 0.03, p.z + -0.95)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addRosCloth(on root: SCNNode) {
        if root.childNode(withName: "htRosCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.roseClimbingCloth()
        c.position = SCNVector3(p.x + 0.9500000000000001, 0.04, p.z + -0.95)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRosBase(on root: SCNNode) {
        if root.childNode(withName: "htRosBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.roseClimbingBase()
        b.position = SCNVector3(p.x + 0.9500000000000001, 0.01, p.z + -0.95)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRosShadow(on root: SCNNode) {
        if root.childNode(withName: "htRosShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRosShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.roseClimbingShadow()
        sh.position = SCNVector3(p.x + 0.9500000000000001, 0.005, p.z + -0.95)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRoseClimbingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
