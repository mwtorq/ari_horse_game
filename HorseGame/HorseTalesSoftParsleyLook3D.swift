import SceneKit
import UIKit

/// Soft HT SoftParsley accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsleyLook3D {

    static func applyAll(on root: SCNNode) {
        addPrsBlooms(on: root)
        addPrsStems(on: root)
        addPrsLeaves(on: root)
        addPrsBees(on: root)
        addPrsDew(on: root)
        addPrsGrass(on: root)
        addPrsButterfly(on: root)
        addPrsStone(on: root)
        addPrsSoil(on: root)
        addPrsCloth(on: root)
        addPrsBase(on: root)
        addPrsShadow(on: root)
        polishSoftParsleyMaterials(on: root)
    }

    private static func addPrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsleyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrsStems(on root: SCNNode) {
        if root.childNode(withName: "htPrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsleyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsleyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrsBees(on root: SCNNode) {
        if root.childNode(withName: "htPrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsleyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrsDew(on root: SCNNode) {
        if root.childNode(withName: "htPrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsleyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsleyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsleyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrsStone(on root: SCNNode) {
        if root.childNode(withName: "htPrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsleyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrsBase(on root: SCNNode) {
        if root.childNode(withName: "htPrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsleyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
