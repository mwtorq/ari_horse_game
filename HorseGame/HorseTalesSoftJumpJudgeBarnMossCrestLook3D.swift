import SceneKit
import UIKit

/// Soft HT SoftJumpJudgeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpJudgeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFBBlooms(on: root)
        addHFBStems(on: root)
        addHFBLeaves(on: root)
        addHFBBees(on: root)
        addHFBDew(on: root)
        addHFBGrass(on: root)
        addHFBButterfly(on: root)
        addHFBStone(on: root)
        addHFBSoil(on: root)
        addHFBCloth(on: root)
        addHFBBase(on: root)
        addHFBShadow(on: root)
        polishSoftJumpJudgeBarnMossCrestMaterials(on: root)
    }

    private static func addHFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpJudgeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFBStems(on root: SCNNode) {
        if root.childNode(withName: "htHFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpJudgeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpJudgeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFBBees(on root: SCNNode) {
        if root.childNode(withName: "htHFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpJudgeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFBDew(on root: SCNNode) {
        if root.childNode(withName: "htHFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpJudgeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpJudgeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpJudgeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFBStone(on root: SCNNode) {
        if root.childNode(withName: "htHFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpJudgeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpJudgeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpJudgeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFBBase(on root: SCNNode) {
        if root.childNode(withName: "htHFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpJudgeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpJudgeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpJudgeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
