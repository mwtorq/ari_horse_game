import SceneKit
import UIKit

/// Soft HT SoftSageBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSagBlooms(on: root)
        addSagStems(on: root)
        addSagLeaves(on: root)
        addSagBees(on: root)
        addSagDew(on: root)
        addSagGrass(on: root)
        addSagButterfly(on: root)
        addSagStone(on: root)
        addSagSoil(on: root)
        addSagCloth(on: root)
        addSagBase(on: root)
        addSagShadow(on: root)
        polishSoftSageBushMaterials(on: root)
    }

    private static func addSagBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSagBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSagStems(on root: SCNNode) {
        if root.childNode(withName: "htSagStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSagLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSagLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSagBees(on root: SCNNode) {
        if root.childNode(withName: "htSagBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSagDew(on root: SCNNode) {
        if root.childNode(withName: "htSagDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSagGrass(on root: SCNNode) {
        if root.childNode(withName: "htSagGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSagButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSagButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSagStone(on root: SCNNode) {
        if root.childNode(withName: "htSagStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSagSoil(on root: SCNNode) {
        if root.childNode(withName: "htSagSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSagCloth(on root: SCNNode) {
        if root.childNode(withName: "htSagCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSagBase(on root: SCNNode) {
        if root.childNode(withName: "htSagBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSagShadow(on root: SCNNode) {
        if root.childNode(withName: "htSagShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSagShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
