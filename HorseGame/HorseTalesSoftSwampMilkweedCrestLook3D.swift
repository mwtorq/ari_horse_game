import SceneKit
import UIKit

/// Soft HT SoftSwampMilkweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwampMilkweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwzBlooms(on: root)
        addSwzStems(on: root)
        addSwzLeaves(on: root)
        addSwzBees(on: root)
        addSwzDew(on: root)
        addSwzGrass(on: root)
        addSwzButterfly(on: root)
        addSwzStone(on: root)
        addSwzSoil(on: root)
        addSwzCloth(on: root)
        addSwzBase(on: root)
        addSwzShadow(on: root)
        polishSoftSwampMilkweedCrestMaterials(on: root)
    }

    private static func addSwzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwampMilkweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwzStems(on root: SCNNode) {
        if root.childNode(withName: "htSwzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwampMilkweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwampMilkweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwzBees(on root: SCNNode) {
        if root.childNode(withName: "htSwzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwampMilkweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwzDew(on root: SCNNode) {
        if root.childNode(withName: "htSwzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwampMilkweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwampMilkweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwampMilkweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwzStone(on root: SCNNode) {
        if root.childNode(withName: "htSwzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwampMilkweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwampMilkweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwampMilkweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwzBase(on root: SCNNode) {
        if root.childNode(withName: "htSwzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwampMilkweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwzShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwampMilkweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwampMilkweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
