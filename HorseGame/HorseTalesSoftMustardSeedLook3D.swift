import SceneKit
import UIKit

/// Soft HT SoftMustardSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addMsdBlooms(on: root)
        addMsdStems(on: root)
        addMsdLeaves(on: root)
        addMsdBees(on: root)
        addMsdDew(on: root)
        addMsdGrass(on: root)
        addMsdButterfly(on: root)
        addMsdStone(on: root)
        addMsdSoil(on: root)
        addMsdCloth(on: root)
        addMsdBase(on: root)
        addMsdShadow(on: root)
        polishSoftMustardSeedMaterials(on: root)
    }

    private static func addMsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsdStems(on root: SCNNode) {
        if root.childNode(withName: "htMsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsdBees(on root: SCNNode) {
        if root.childNode(withName: "htMsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsdDew(on root: SCNNode) {
        if root.childNode(withName: "htMsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsdStone(on root: SCNNode) {
        if root.childNode(withName: "htMsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsdBase(on root: SCNNode) {
        if root.childNode(withName: "htMsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
