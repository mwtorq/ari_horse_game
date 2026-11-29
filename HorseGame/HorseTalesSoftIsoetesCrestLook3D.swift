import SceneKit
import UIKit

/// Soft HT SoftIsoetesCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIsoetesCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWaaBlooms(on: root)
        addWaaStems(on: root)
        addWaaLeaves(on: root)
        addWaaBees(on: root)
        addWaaDew(on: root)
        addWaaGrass(on: root)
        addWaaButterfly(on: root)
        addWaaStone(on: root)
        addWaaSoil(on: root)
        addWaaCloth(on: root)
        addWaaBase(on: root)
        addWaaShadow(on: root)
        polishSoftIsoetesCrestMaterials(on: root)
    }

    private static func addWaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIsoetesCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaaStems(on root: SCNNode) {
        if root.childNode(withName: "htWaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIsoetesCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIsoetesCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWaaBees(on root: SCNNode) {
        if root.childNode(withName: "htWaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIsoetesCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaaDew(on root: SCNNode) {
        if root.childNode(withName: "htWaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIsoetesCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htWaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIsoetesCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIsoetesCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaaStone(on root: SCNNode) {
        if root.childNode(withName: "htWaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIsoetesCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htWaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIsoetesCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htWaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIsoetesCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaaBase(on root: SCNNode) {
        if root.childNode(withName: "htWaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIsoetesCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htWaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIsoetesCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIsoetesCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
