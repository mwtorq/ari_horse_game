import SceneKit
import UIKit

/// Soft HT SoftWerkmanWarriorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWerkmanWarriorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHBBlooms(on: root)
        addCHBStems(on: root)
        addCHBLeaves(on: root)
        addCHBBees(on: root)
        addCHBDew(on: root)
        addCHBGrass(on: root)
        addCHBButterfly(on: root)
        addCHBStone(on: root)
        addCHBSoil(on: root)
        addCHBCloth(on: root)
        addCHBBase(on: root)
        addCHBShadow(on: root)
        polishSoftWerkmanWarriorMossCrestMaterials(on: root)
    }

    private static func addCHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWerkmanWarriorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHBStems(on root: SCNNode) {
        if root.childNode(withName: "htCHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWerkmanWarriorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWerkmanWarriorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHBBees(on root: SCNNode) {
        if root.childNode(withName: "htCHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWerkmanWarriorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHBDew(on root: SCNNode) {
        if root.childNode(withName: "htCHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWerkmanWarriorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWerkmanWarriorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWerkmanWarriorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHBStone(on root: SCNNode) {
        if root.childNode(withName: "htCHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWerkmanWarriorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWerkmanWarriorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWerkmanWarriorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHBBase(on root: SCNNode) {
        if root.childNode(withName: "htCHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWerkmanWarriorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWerkmanWarriorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWerkmanWarriorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
