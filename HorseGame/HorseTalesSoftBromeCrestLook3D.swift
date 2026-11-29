import SceneKit
import UIKit

/// Soft HT SoftBromeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBromeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBrmBlooms(on: root)
        addBrmStems(on: root)
        addBrmLeaves(on: root)
        addBrmBees(on: root)
        addBrmDew(on: root)
        addBrmGrass(on: root)
        addBrmButterfly(on: root)
        addBrmStone(on: root)
        addBrmSoil(on: root)
        addBrmCloth(on: root)
        addBrmBase(on: root)
        addBrmShadow(on: root)
        polishSoftBromeCrestMaterials(on: root)
    }

    private static func addBrmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBromeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrmStems(on root: SCNNode) {
        if root.childNode(withName: "htBrmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBromeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBromeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrmBees(on root: SCNNode) {
        if root.childNode(withName: "htBrmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBromeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrmDew(on root: SCNNode) {
        if root.childNode(withName: "htBrmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBromeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrmGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBromeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBromeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrmStone(on root: SCNNode) {
        if root.childNode(withName: "htBrmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBromeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrmSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBromeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrmCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBromeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrmBase(on root: SCNNode) {
        if root.childNode(withName: "htBrmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBromeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrmShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBromeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBromeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
