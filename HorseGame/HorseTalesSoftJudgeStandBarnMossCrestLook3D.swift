import SceneKit
import UIKit

/// Soft HT SoftJudgeStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJudgeStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJJBlooms(on: root)
        addGJJStems(on: root)
        addGJJLeaves(on: root)
        addGJJBees(on: root)
        addGJJDew(on: root)
        addGJJGrass(on: root)
        addGJJButterfly(on: root)
        addGJJStone(on: root)
        addGJJSoil(on: root)
        addGJJCloth(on: root)
        addGJJBase(on: root)
        addGJJShadow(on: root)
        polishSoftJudgeStandBarnMossCrestMaterials(on: root)
    }

    private static func addGJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJudgeStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJJStems(on root: SCNNode) {
        if root.childNode(withName: "htGJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJudgeStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJudgeStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJJBees(on root: SCNNode) {
        if root.childNode(withName: "htGJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJudgeStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJJDew(on root: SCNNode) {
        if root.childNode(withName: "htGJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJudgeStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJudgeStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJudgeStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJJStone(on root: SCNNode) {
        if root.childNode(withName: "htGJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJudgeStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJudgeStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJudgeStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJJBase(on root: SCNNode) {
        if root.childNode(withName: "htGJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJudgeStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJudgeStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJudgeStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
