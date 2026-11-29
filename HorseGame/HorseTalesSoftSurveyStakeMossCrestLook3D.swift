import SceneKit
import UIKit

/// Soft HT SoftSurveyStakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurveyStakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZWBlooms(on: root)
        addCZWStems(on: root)
        addCZWLeaves(on: root)
        addCZWBees(on: root)
        addCZWDew(on: root)
        addCZWGrass(on: root)
        addCZWButterfly(on: root)
        addCZWStone(on: root)
        addCZWSoil(on: root)
        addCZWCloth(on: root)
        addCZWBase(on: root)
        addCZWShadow(on: root)
        polishSoftSurveyStakeMossCrestMaterials(on: root)
    }

    private static func addCZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurveyStakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZWStems(on root: SCNNode) {
        if root.childNode(withName: "htCZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurveyStakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurveyStakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZWBees(on root: SCNNode) {
        if root.childNode(withName: "htCZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurveyStakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZWDew(on root: SCNNode) {
        if root.childNode(withName: "htCZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurveyStakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurveyStakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurveyStakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZWStone(on root: SCNNode) {
        if root.childNode(withName: "htCZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurveyStakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurveyStakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurveyStakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZWBase(on root: SCNNode) {
        if root.childNode(withName: "htCZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurveyStakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurveyStakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurveyStakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
