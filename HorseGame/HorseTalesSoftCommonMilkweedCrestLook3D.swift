import SceneKit
import UIKit

/// Soft HT SoftCommonMilkweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonMilkweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmzBlooms(on: root)
        addCmzStems(on: root)
        addCmzLeaves(on: root)
        addCmzBees(on: root)
        addCmzDew(on: root)
        addCmzGrass(on: root)
        addCmzButterfly(on: root)
        addCmzStone(on: root)
        addCmzSoil(on: root)
        addCmzCloth(on: root)
        addCmzBase(on: root)
        addCmzShadow(on: root)
        polishSoftCommonMilkweedCrestMaterials(on: root)
    }

    private static func addCmzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonMilkweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmzStems(on root: SCNNode) {
        if root.childNode(withName: "htCmzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonMilkweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonMilkweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmzBees(on root: SCNNode) {
        if root.childNode(withName: "htCmzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonMilkweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmzDew(on root: SCNNode) {
        if root.childNode(withName: "htCmzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonMilkweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmzGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonMilkweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonMilkweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmzStone(on root: SCNNode) {
        if root.childNode(withName: "htCmzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonMilkweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmzSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCommonMilkweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmzCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCommonMilkweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmzBase(on root: SCNNode) {
        if root.childNode(withName: "htCmzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCommonMilkweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmzShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmzShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCommonMilkweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonMilkweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
