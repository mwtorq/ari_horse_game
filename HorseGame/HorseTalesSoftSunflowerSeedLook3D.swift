import SceneKit
import UIKit

/// Soft HT SoftSunflowerSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunflowerSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addSfsBlooms(on: root)
        addSfsStems(on: root)
        addSfsLeaves(on: root)
        addSfsBees(on: root)
        addSfsDew(on: root)
        addSfsGrass(on: root)
        addSfsButterfly(on: root)
        addSfsStone(on: root)
        addSfsSoil(on: root)
        addSfsCloth(on: root)
        addSfsBase(on: root)
        addSfsShadow(on: root)
        polishSoftSunflowerSeedMaterials(on: root)
    }

    private static func addSfsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunflowerSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfsStems(on root: SCNNode) {
        if root.childNode(withName: "htSfsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunflowerSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunflowerSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfsBees(on root: SCNNode) {
        if root.childNode(withName: "htSfsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunflowerSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfsDew(on root: SCNNode) {
        if root.childNode(withName: "htSfsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunflowerSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunflowerSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunflowerSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfsStone(on root: SCNNode) {
        if root.childNode(withName: "htSfsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunflowerSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunflowerSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunflowerSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfsBase(on root: SCNNode) {
        if root.childNode(withName: "htSfsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunflowerSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunflowerSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunflowerSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
