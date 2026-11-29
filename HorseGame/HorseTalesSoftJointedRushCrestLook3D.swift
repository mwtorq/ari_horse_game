import SceneKit
import UIKit

/// Soft HT SoftJointedRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJointedRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDggBlooms(on: root)
        addDggStems(on: root)
        addDggLeaves(on: root)
        addDggBees(on: root)
        addDggDew(on: root)
        addDggGrass(on: root)
        addDggButterfly(on: root)
        addDggStone(on: root)
        addDggSoil(on: root)
        addDggCloth(on: root)
        addDggBase(on: root)
        addDggShadow(on: root)
        polishSoftJointedRushCrestMaterials(on: root)
    }

    private static func addDggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJointedRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDggStems(on root: SCNNode) {
        if root.childNode(withName: "htDggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJointedRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJointedRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDggBees(on root: SCNNode) {
        if root.childNode(withName: "htDggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJointedRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDggDew(on root: SCNNode) {
        if root.childNode(withName: "htDggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJointedRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDggGrass(on root: SCNNode) {
        if root.childNode(withName: "htDggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJointedRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJointedRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDggStone(on root: SCNNode) {
        if root.childNode(withName: "htDggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJointedRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDggSoil(on root: SCNNode) {
        if root.childNode(withName: "htDggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointedRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDggCloth(on root: SCNNode) {
        if root.childNode(withName: "htDggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointedRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDggBase(on root: SCNNode) {
        if root.childNode(withName: "htDggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointedRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDggShadow(on root: SCNNode) {
        if root.childNode(withName: "htDggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDggShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointedRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJointedRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
