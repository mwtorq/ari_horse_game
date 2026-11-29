import SceneKit
import UIKit

/// Soft HT SoftSunflowerSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunflowerSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSfuBlooms(on: root)
        addSfuStems(on: root)
        addSfuLeaves(on: root)
        addSfuBees(on: root)
        addSfuDew(on: root)
        addSfuGrass(on: root)
        addSfuButterfly(on: root)
        addSfuStone(on: root)
        addSfuSoil(on: root)
        addSfuCloth(on: root)
        addSfuBase(on: root)
        addSfuShadow(on: root)
        polishSoftSunflowerSeedCrestMaterials(on: root)
    }

    private static func addSfuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunflowerSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfuStems(on root: SCNNode) {
        if root.childNode(withName: "htSfuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunflowerSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunflowerSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfuBees(on root: SCNNode) {
        if root.childNode(withName: "htSfuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunflowerSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfuDew(on root: SCNNode) {
        if root.childNode(withName: "htSfuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunflowerSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunflowerSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunflowerSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfuStone(on root: SCNNode) {
        if root.childNode(withName: "htSfuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunflowerSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunflowerSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunflowerSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfuBase(on root: SCNNode) {
        if root.childNode(withName: "htSfuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunflowerSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunflowerSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunflowerSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
