import SceneKit
import UIKit

/// Soft HT SoftJudgeBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJudgeBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFONBlooms(on: root)
        addFONStems(on: root)
        addFONLeaves(on: root)
        addFONBees(on: root)
        addFONDew(on: root)
        addFONGrass(on: root)
        addFONButterfly(on: root)
        addFONStone(on: root)
        addFONSoil(on: root)
        addFONCloth(on: root)
        addFONBase(on: root)
        addFONShadow(on: root)
        polishSoftJudgeBoxBarnMossCrestMaterials(on: root)
    }

    private static func addFONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJudgeBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFONStems(on root: SCNNode) {
        if root.childNode(withName: "htFONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJudgeBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJudgeBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFONBees(on root: SCNNode) {
        if root.childNode(withName: "htFONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJudgeBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFONDew(on root: SCNNode) {
        if root.childNode(withName: "htFONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJudgeBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFONGrass(on root: SCNNode) {
        if root.childNode(withName: "htFONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJudgeBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJudgeBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFONStone(on root: SCNNode) {
        if root.childNode(withName: "htFONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJudgeBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFONSoil(on root: SCNNode) {
        if root.childNode(withName: "htFONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJudgeBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFONCloth(on root: SCNNode) {
        if root.childNode(withName: "htFONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJudgeBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFONBase(on root: SCNNode) {
        if root.childNode(withName: "htFONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJudgeBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFONShadow(on root: SCNNode) {
        if root.childNode(withName: "htFONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFONShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJudgeBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJudgeBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
