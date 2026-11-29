import SceneKit
import UIKit

/// Soft HT SoftUnloaderValveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnloaderValveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMBBlooms(on: root)
        addEMBStems(on: root)
        addEMBLeaves(on: root)
        addEMBBees(on: root)
        addEMBDew(on: root)
        addEMBGrass(on: root)
        addEMBButterfly(on: root)
        addEMBStone(on: root)
        addEMBSoil(on: root)
        addEMBCloth(on: root)
        addEMBBase(on: root)
        addEMBShadow(on: root)
        polishSoftUnloaderValveMossCrestMaterials(on: root)
    }

    private static func addEMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnloaderValveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMBStems(on root: SCNNode) {
        if root.childNode(withName: "htEMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnloaderValveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnloaderValveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMBBees(on root: SCNNode) {
        if root.childNode(withName: "htEMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnloaderValveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMBDew(on root: SCNNode) {
        if root.childNode(withName: "htEMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnloaderValveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnloaderValveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnloaderValveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMBStone(on root: SCNNode) {
        if root.childNode(withName: "htEMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnloaderValveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnloaderValveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnloaderValveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMBBase(on root: SCNNode) {
        if root.childNode(withName: "htEMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnloaderValveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnloaderValveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnloaderValveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
