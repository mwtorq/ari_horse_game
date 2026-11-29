import SceneKit
import UIKit

/// Soft HT SoftSwampMilkweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwampMilkweedLook3D {

    static func applyAll(on root: SCNNode) {
        addSwkBlooms(on: root)
        addSwkStems(on: root)
        addSwkLeaves(on: root)
        addSwkBees(on: root)
        addSwkDew(on: root)
        addSwkGrass(on: root)
        addSwkButterfly(on: root)
        addSwkStone(on: root)
        addSwkSoil(on: root)
        addSwkCloth(on: root)
        addSwkBase(on: root)
        addSwkShadow(on: root)
        polishSoftSwampMilkweedMaterials(on: root)
    }

    private static func addSwkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwampMilkweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwkStems(on root: SCNNode) {
        if root.childNode(withName: "htSwkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwampMilkweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwampMilkweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwkBees(on root: SCNNode) {
        if root.childNode(withName: "htSwkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwampMilkweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwkDew(on root: SCNNode) {
        if root.childNode(withName: "htSwkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwampMilkweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwampMilkweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwampMilkweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwkStone(on root: SCNNode) {
        if root.childNode(withName: "htSwkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwampMilkweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwampMilkweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwampMilkweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwkBase(on root: SCNNode) {
        if root.childNode(withName: "htSwkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwampMilkweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwampMilkweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwampMilkweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
