import SceneKit
import UIKit

/// Soft HT SoftSclerophytonCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSclerophytonCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLviBlooms(on: root)
        addLviStems(on: root)
        addLviLeaves(on: root)
        addLviBees(on: root)
        addLviDew(on: root)
        addLviGrass(on: root)
        addLviButterfly(on: root)
        addLviStone(on: root)
        addLviSoil(on: root)
        addLviCloth(on: root)
        addLviBase(on: root)
        addLviShadow(on: root)
        polishSoftSclerophytonCrestMaterials(on: root)
    }

    private static func addLviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSclerophytonCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLviStems(on root: SCNNode) {
        if root.childNode(withName: "htLviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSclerophytonCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSclerophytonCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLviBees(on root: SCNNode) {
        if root.childNode(withName: "htLviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSclerophytonCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLviDew(on root: SCNNode) {
        if root.childNode(withName: "htLviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSclerophytonCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLviGrass(on root: SCNNode) {
        if root.childNode(withName: "htLviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSclerophytonCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSclerophytonCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLviStone(on root: SCNNode) {
        if root.childNode(withName: "htLviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSclerophytonCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLviSoil(on root: SCNNode) {
        if root.childNode(withName: "htLviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSclerophytonCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLviCloth(on root: SCNNode) {
        if root.childNode(withName: "htLviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSclerophytonCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLviBase(on root: SCNNode) {
        if root.childNode(withName: "htLviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSclerophytonCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLviShadow(on root: SCNNode) {
        if root.childNode(withName: "htLviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLviShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSclerophytonCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSclerophytonCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
