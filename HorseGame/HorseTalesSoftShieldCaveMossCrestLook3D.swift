import SceneKit
import UIKit

/// Soft HT SoftShieldCaveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldCaveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGgyBlooms(on: root)
        addGgyStems(on: root)
        addGgyLeaves(on: root)
        addGgyBees(on: root)
        addGgyDew(on: root)
        addGgyGrass(on: root)
        addGgyButterfly(on: root)
        addGgyStone(on: root)
        addGgySoil(on: root)
        addGgyCloth(on: root)
        addGgyBase(on: root)
        addGgyShadow(on: root)
        polishSoftShieldCaveMossCrestMaterials(on: root)
    }

    private static func addGgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldCaveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgyStems(on root: SCNNode) {
        if root.childNode(withName: "htGgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldCaveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldCaveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGgyBees(on root: SCNNode) {
        if root.childNode(withName: "htGgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldCaveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgyDew(on root: SCNNode) {
        if root.childNode(withName: "htGgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldCaveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htGgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldCaveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldCaveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgyStone(on root: SCNNode) {
        if root.childNode(withName: "htGgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldCaveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGgySoil(on root: SCNNode) {
        if root.childNode(withName: "htGgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldCaveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htGgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldCaveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgyBase(on root: SCNNode) {
        if root.childNode(withName: "htGgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldCaveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htGgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldCaveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldCaveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
