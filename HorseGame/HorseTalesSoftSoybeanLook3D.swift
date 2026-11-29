import SceneKit
import UIKit

/// Soft HT SoftSoybean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoybeanLook3D {

    static func applyAll(on root: SCNNode) {
        addSsyBlooms(on: root)
        addSsyStems(on: root)
        addSsyLeaves(on: root)
        addSsyBees(on: root)
        addSsyDew(on: root)
        addSsyGrass(on: root)
        addSsyButterfly(on: root)
        addSsyStone(on: root)
        addSsySoil(on: root)
        addSsyCloth(on: root)
        addSsyBase(on: root)
        addSsyShadow(on: root)
        polishSoftSoybeanMaterials(on: root)
    }

    private static func addSsyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoybeanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsyStems(on root: SCNNode) {
        if root.childNode(withName: "htSsyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoybeanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoybeanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsyBees(on root: SCNNode) {
        if root.childNode(withName: "htSsyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoybeanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsyDew(on root: SCNNode) {
        if root.childNode(withName: "htSsyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoybeanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoybeanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoybeanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsyStone(on root: SCNNode) {
        if root.childNode(withName: "htSsyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoybeanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsySoil(on root: SCNNode) {
        if root.childNode(withName: "htSsySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoybeanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoybeanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsyBase(on root: SCNNode) {
        if root.childNode(withName: "htSsyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoybeanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoybeanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoybeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
