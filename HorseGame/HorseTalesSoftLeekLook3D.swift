import SceneKit
import UIKit

/// Soft HT SoftLeek accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeekLook3D {

    static func applyAll(on root: SCNNode) {
        addLekBlooms(on: root)
        addLekStems(on: root)
        addLekLeaves(on: root)
        addLekBees(on: root)
        addLekDew(on: root)
        addLekGrass(on: root)
        addLekButterfly(on: root)
        addLekStone(on: root)
        addLekSoil(on: root)
        addLekCloth(on: root)
        addLekBase(on: root)
        addLekShadow(on: root)
        polishSoftLeekMaterials(on: root)
    }

    private static func addLekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeekBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLekStems(on root: SCNNode) {
        if root.childNode(withName: "htLekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeekStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeekLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLekBees(on root: SCNNode) {
        if root.childNode(withName: "htLekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeekBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLekDew(on root: SCNNode) {
        if root.childNode(withName: "htLekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeekDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLekGrass(on root: SCNNode) {
        if root.childNode(withName: "htLekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeekGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeekButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLekStone(on root: SCNNode) {
        if root.childNode(withName: "htLekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeekStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLekSoil(on root: SCNNode) {
        if root.childNode(withName: "htLekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeekSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLekCloth(on root: SCNNode) {
        if root.childNode(withName: "htLekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeekCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLekBase(on root: SCNNode) {
        if root.childNode(withName: "htLekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeekBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLekShadow(on root: SCNNode) {
        if root.childNode(withName: "htLekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLekShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeekShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeekMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
