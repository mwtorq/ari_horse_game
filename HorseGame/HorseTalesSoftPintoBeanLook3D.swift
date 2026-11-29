import SceneKit
import UIKit

/// Soft HT SoftPintoBean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPintoBeanLook3D {

    static func applyAll(on root: SCNNode) {
        addPntBlooms(on: root)
        addPntStems(on: root)
        addPntLeaves(on: root)
        addPntBees(on: root)
        addPntDew(on: root)
        addPntGrass(on: root)
        addPntButterfly(on: root)
        addPntStone(on: root)
        addPntSoil(on: root)
        addPntCloth(on: root)
        addPntBase(on: root)
        addPntShadow(on: root)
        polishSoftPintoBeanMaterials(on: root)
    }

    private static func addPntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPintoBeanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPntStems(on root: SCNNode) {
        if root.childNode(withName: "htPntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPintoBeanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPintoBeanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPntBees(on root: SCNNode) {
        if root.childNode(withName: "htPntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPintoBeanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPntDew(on root: SCNNode) {
        if root.childNode(withName: "htPntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPintoBeanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPntGrass(on root: SCNNode) {
        if root.childNode(withName: "htPntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPintoBeanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPintoBeanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPntStone(on root: SCNNode) {
        if root.childNode(withName: "htPntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPintoBeanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPntSoil(on root: SCNNode) {
        if root.childNode(withName: "htPntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPntCloth(on root: SCNNode) {
        if root.childNode(withName: "htPntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPntBase(on root: SCNNode) {
        if root.childNode(withName: "htPntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPntShadow(on root: SCNNode) {
        if root.childNode(withName: "htPntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPintoBeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
