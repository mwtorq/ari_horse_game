import SceneKit
import UIKit

/// Soft HT SoftExerciseSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExerciseSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKMBlooms(on: root)
        addGKMStems(on: root)
        addGKMLeaves(on: root)
        addGKMBees(on: root)
        addGKMDew(on: root)
        addGKMGrass(on: root)
        addGKMButterfly(on: root)
        addGKMStone(on: root)
        addGKMSoil(on: root)
        addGKMCloth(on: root)
        addGKMBase(on: root)
        addGKMShadow(on: root)
        polishSoftExerciseSaddleMossCrestMaterials(on: root)
    }

    private static func addGKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softExerciseSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKMStems(on root: SCNNode) {
        if root.childNode(withName: "htGKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softExerciseSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softExerciseSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKMBees(on root: SCNNode) {
        if root.childNode(withName: "htGKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softExerciseSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKMDew(on root: SCNNode) {
        if root.childNode(withName: "htGKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softExerciseSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softExerciseSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softExerciseSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKMStone(on root: SCNNode) {
        if root.childNode(withName: "htGKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softExerciseSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softExerciseSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softExerciseSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKMBase(on root: SCNNode) {
        if root.childNode(withName: "htGKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softExerciseSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softExerciseSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExerciseSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
