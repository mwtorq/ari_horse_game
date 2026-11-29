import SceneKit
import UIKit

/// Soft HT SoftDillSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addDldBlooms(on: root)
        addDldStems(on: root)
        addDldLeaves(on: root)
        addDldBees(on: root)
        addDldDew(on: root)
        addDldGrass(on: root)
        addDldButterfly(on: root)
        addDldStone(on: root)
        addDldSoil(on: root)
        addDldCloth(on: root)
        addDldBase(on: root)
        addDldShadow(on: root)
        polishSoftDillSeedMaterials(on: root)
    }

    private static func addDldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDldStems(on root: SCNNode) {
        if root.childNode(withName: "htDldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDldBees(on root: SCNNode) {
        if root.childNode(withName: "htDldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDldDew(on root: SCNNode) {
        if root.childNode(withName: "htDldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDldGrass(on root: SCNNode) {
        if root.childNode(withName: "htDldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDldStone(on root: SCNNode) {
        if root.childNode(withName: "htDldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDldSoil(on root: SCNNode) {
        if root.childNode(withName: "htDldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDldCloth(on root: SCNNode) {
        if root.childNode(withName: "htDldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDldBase(on root: SCNNode) {
        if root.childNode(withName: "htDldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDldShadow(on root: SCNNode) {
        if root.childNode(withName: "htDldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDldShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
