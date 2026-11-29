import SceneKit
import UIKit

/// Soft HT SoftOat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatLook3D {

    static func applyAll(on root: SCNNode) {
        addOaaBlooms(on: root)
        addOaaStems(on: root)
        addOaaLeaves(on: root)
        addOaaBees(on: root)
        addOaaDew(on: root)
        addOaaGrass(on: root)
        addOaaButterfly(on: root)
        addOaaStone(on: root)
        addOaaSoil(on: root)
        addOaaCloth(on: root)
        addOaaBase(on: root)
        addOaaShadow(on: root)
        polishSoftOatMaterials(on: root)
    }

    private static func addOaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaaStems(on root: SCNNode) {
        if root.childNode(withName: "htOaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOaaBees(on root: SCNNode) {
        if root.childNode(withName: "htOaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaaDew(on root: SCNNode) {
        if root.childNode(withName: "htOaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htOaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaaStone(on root: SCNNode) {
        if root.childNode(withName: "htOaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htOaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htOaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaaBase(on root: SCNNode) {
        if root.childNode(withName: "htOaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htOaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOatShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
