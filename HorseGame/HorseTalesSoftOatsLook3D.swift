import SceneKit
import UIKit

/// Soft HT SoftOats accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatsLook3D {

    static func applyAll(on root: SCNNode) {
        addSotBlooms(on: root)
        addSotStems(on: root)
        addSotLeaves(on: root)
        addSotBees(on: root)
        addSotDew(on: root)
        addSotGrass(on: root)
        addSotButterfly(on: root)
        addSotStone(on: root)
        addSotSoil(on: root)
        addSotCloth(on: root)
        addSotBase(on: root)
        addSotShadow(on: root)
        polishSoftOatsMaterials(on: root)
    }

    private static func addSotBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSotBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatsBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSotStems(on root: SCNNode) {
        if root.childNode(withName: "htSotStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatsStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSotLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSotLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatsLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSotBees(on root: SCNNode) {
        if root.childNode(withName: "htSotBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatsBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSotDew(on root: SCNNode) {
        if root.childNode(withName: "htSotDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatsDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSotGrass(on root: SCNNode) {
        if root.childNode(withName: "htSotGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatsGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSotButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSotButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatsButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSotStone(on root: SCNNode) {
        if root.childNode(withName: "htSotStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatsStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSotSoil(on root: SCNNode) {
        if root.childNode(withName: "htSotSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatsSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSotCloth(on root: SCNNode) {
        if root.childNode(withName: "htSotCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatsCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSotBase(on root: SCNNode) {
        if root.childNode(withName: "htSotBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatsBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSotShadow(on root: SCNNode) {
        if root.childNode(withName: "htSotShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSotShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatsShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatsMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
