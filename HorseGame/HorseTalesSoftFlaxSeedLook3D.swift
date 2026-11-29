import SceneKit
import UIKit

/// Soft HT SoftFlaxSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addFlxBlooms(on: root)
        addFlxStems(on: root)
        addFlxLeaves(on: root)
        addFlxBees(on: root)
        addFlxDew(on: root)
        addFlxGrass(on: root)
        addFlxButterfly(on: root)
        addFlxStone(on: root)
        addFlxSoil(on: root)
        addFlxCloth(on: root)
        addFlxBase(on: root)
        addFlxShadow(on: root)
        polishSoftFlaxSeedMaterials(on: root)
    }

    private static func addFlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlxStems(on root: SCNNode) {
        if root.childNode(withName: "htFlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFlxBees(on root: SCNNode) {
        if root.childNode(withName: "htFlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlxDew(on root: SCNNode) {
        if root.childNode(withName: "htFlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlxStone(on root: SCNNode) {
        if root.childNode(withName: "htFlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlxBase(on root: SCNNode) {
        if root.childNode(withName: "htFlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
