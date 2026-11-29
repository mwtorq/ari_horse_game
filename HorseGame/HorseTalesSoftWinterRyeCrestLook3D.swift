import SceneKit
import UIKit

/// Soft HT SoftWinterRyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterRyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUhhBlooms(on: root)
        addUhhStems(on: root)
        addUhhLeaves(on: root)
        addUhhBees(on: root)
        addUhhDew(on: root)
        addUhhGrass(on: root)
        addUhhButterfly(on: root)
        addUhhStone(on: root)
        addUhhSoil(on: root)
        addUhhCloth(on: root)
        addUhhBase(on: root)
        addUhhShadow(on: root)
        polishSoftWinterRyeCrestMaterials(on: root)
    }

    private static func addUhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterRyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUhhStems(on root: SCNNode) {
        if root.childNode(withName: "htUhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterRyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterRyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUhhBees(on root: SCNNode) {
        if root.childNode(withName: "htUhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterRyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUhhDew(on root: SCNNode) {
        if root.childNode(withName: "htUhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterRyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htUhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterRyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterRyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUhhStone(on root: SCNNode) {
        if root.childNode(withName: "htUhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterRyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htUhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterRyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htUhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterRyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUhhBase(on root: SCNNode) {
        if root.childNode(withName: "htUhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterRyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htUhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUhhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterRyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterRyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
