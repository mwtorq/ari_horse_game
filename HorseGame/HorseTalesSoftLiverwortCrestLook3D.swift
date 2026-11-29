import SceneKit
import UIKit

/// Soft HT SoftLiverwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiverwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFaaBlooms(on: root)
        addFaaStems(on: root)
        addFaaLeaves(on: root)
        addFaaBees(on: root)
        addFaaDew(on: root)
        addFaaGrass(on: root)
        addFaaButterfly(on: root)
        addFaaStone(on: root)
        addFaaSoil(on: root)
        addFaaCloth(on: root)
        addFaaBase(on: root)
        addFaaShadow(on: root)
        polishSoftLiverwortCrestMaterials(on: root)
    }

    private static func addFaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiverwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaaStems(on root: SCNNode) {
        if root.childNode(withName: "htFaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiverwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiverwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFaaBees(on root: SCNNode) {
        if root.childNode(withName: "htFaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiverwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaaDew(on root: SCNNode) {
        if root.childNode(withName: "htFaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiverwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htFaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiverwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiverwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaaStone(on root: SCNNode) {
        if root.childNode(withName: "htFaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiverwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htFaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htFaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaaBase(on root: SCNNode) {
        if root.childNode(withName: "htFaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htFaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiverwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
