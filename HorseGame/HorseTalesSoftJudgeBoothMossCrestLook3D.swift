import SceneKit
import UIKit

/// Soft HT SoftJudgeBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJudgeBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATCBlooms(on: root)
        addATCStems(on: root)
        addATCLeaves(on: root)
        addATCBees(on: root)
        addATCDew(on: root)
        addATCGrass(on: root)
        addATCButterfly(on: root)
        addATCStone(on: root)
        addATCSoil(on: root)
        addATCCloth(on: root)
        addATCBase(on: root)
        addATCShadow(on: root)
        polishSoftJudgeBoothMossCrestMaterials(on: root)
    }

    private static func addATCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJudgeBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATCStems(on root: SCNNode) {
        if root.childNode(withName: "htATCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJudgeBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJudgeBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATCBees(on root: SCNNode) {
        if root.childNode(withName: "htATCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJudgeBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATCDew(on root: SCNNode) {
        if root.childNode(withName: "htATCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJudgeBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATCGrass(on root: SCNNode) {
        if root.childNode(withName: "htATCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJudgeBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJudgeBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATCStone(on root: SCNNode) {
        if root.childNode(withName: "htATCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJudgeBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATCSoil(on root: SCNNode) {
        if root.childNode(withName: "htATCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJudgeBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATCCloth(on root: SCNNode) {
        if root.childNode(withName: "htATCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJudgeBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATCBase(on root: SCNNode) {
        if root.childNode(withName: "htATCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJudgeBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATCShadow(on root: SCNNode) {
        if root.childNode(withName: "htATCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJudgeBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJudgeBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
