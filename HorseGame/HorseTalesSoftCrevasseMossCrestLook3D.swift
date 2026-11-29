import SceneKit
import UIKit

/// Soft HT SoftCrevasseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrevasseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLswBlooms(on: root)
        addLswStems(on: root)
        addLswLeaves(on: root)
        addLswBees(on: root)
        addLswDew(on: root)
        addLswGrass(on: root)
        addLswButterfly(on: root)
        addLswStone(on: root)
        addLswSoil(on: root)
        addLswCloth(on: root)
        addLswBase(on: root)
        addLswShadow(on: root)
        polishSoftCrevasseMossCrestMaterials(on: root)
    }

    private static func addLswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrevasseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLswStems(on root: SCNNode) {
        if root.childNode(withName: "htLswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrevasseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrevasseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLswBees(on root: SCNNode) {
        if root.childNode(withName: "htLswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrevasseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLswDew(on root: SCNNode) {
        if root.childNode(withName: "htLswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrevasseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLswGrass(on root: SCNNode) {
        if root.childNode(withName: "htLswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrevasseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrevasseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLswStone(on root: SCNNode) {
        if root.childNode(withName: "htLswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrevasseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLswSoil(on root: SCNNode) {
        if root.childNode(withName: "htLswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrevasseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLswCloth(on root: SCNNode) {
        if root.childNode(withName: "htLswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrevasseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLswBase(on root: SCNNode) {
        if root.childNode(withName: "htLswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrevasseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLswShadow(on root: SCNNode) {
        if root.childNode(withName: "htLswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLswShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrevasseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrevasseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
