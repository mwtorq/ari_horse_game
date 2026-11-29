import SceneKit
import UIKit

/// Soft HT SoftSmartweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmartweedLook3D {

    static func applyAll(on root: SCNNode) {
        addSmkBlooms(on: root)
        addSmkStems(on: root)
        addSmkLeaves(on: root)
        addSmkBees(on: root)
        addSmkDew(on: root)
        addSmkGrass(on: root)
        addSmkButterfly(on: root)
        addSmkStone(on: root)
        addSmkSoil(on: root)
        addSmkCloth(on: root)
        addSmkBase(on: root)
        addSmkShadow(on: root)
        polishSoftSmartweedMaterials(on: root)
    }

    private static func addSmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmartweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmkStems(on root: SCNNode) {
        if root.childNode(withName: "htSmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmartweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmartweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmkBees(on root: SCNNode) {
        if root.childNode(withName: "htSmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmartweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmkDew(on root: SCNNode) {
        if root.childNode(withName: "htSmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmartweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmartweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmartweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmkStone(on root: SCNNode) {
        if root.childNode(withName: "htSmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmartweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmartweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmartweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmkBase(on root: SCNNode) {
        if root.childNode(withName: "htSmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmartweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmartweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmartweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
