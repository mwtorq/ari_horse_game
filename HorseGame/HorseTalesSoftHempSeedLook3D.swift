import SceneKit
import UIKit

/// Soft HT SoftHempSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHempSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addHmpBlooms(on: root)
        addHmpStems(on: root)
        addHmpLeaves(on: root)
        addHmpBees(on: root)
        addHmpDew(on: root)
        addHmpGrass(on: root)
        addHmpButterfly(on: root)
        addHmpStone(on: root)
        addHmpSoil(on: root)
        addHmpCloth(on: root)
        addHmpBase(on: root)
        addHmpShadow(on: root)
        polishSoftHempSeedMaterials(on: root)
    }

    private static func addHmpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHempSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmpStems(on root: SCNNode) {
        if root.childNode(withName: "htHmpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHempSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHempSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmpBees(on root: SCNNode) {
        if root.childNode(withName: "htHmpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHempSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmpDew(on root: SCNNode) {
        if root.childNode(withName: "htHmpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHempSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmpGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHempSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHempSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmpStone(on root: SCNNode) {
        if root.childNode(withName: "htHmpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHempSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmpSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHempSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmpCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHempSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmpBase(on root: SCNNode) {
        if root.childNode(withName: "htHmpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHempSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmpShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHempSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHempSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
