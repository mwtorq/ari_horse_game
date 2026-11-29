import SceneKit
import UIKit

/// Soft HT SoftBobbinGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDKBlooms(on: root)
        addKDKStems(on: root)
        addKDKLeaves(on: root)
        addKDKBees(on: root)
        addKDKDew(on: root)
        addKDKGrass(on: root)
        addKDKButterfly(on: root)
        addKDKStone(on: root)
        addKDKSoil(on: root)
        addKDKCloth(on: root)
        addKDKBase(on: root)
        addKDKShadow(on: root)
        polishSoftBobbinGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDKStems(on root: SCNNode) {
        if root.childNode(withName: "htKDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDKBees(on root: SCNNode) {
        if root.childNode(withName: "htKDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDKDew(on root: SCNNode) {
        if root.childNode(withName: "htKDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDKStone(on root: SCNNode) {
        if root.childNode(withName: "htKDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDKBase(on root: SCNNode) {
        if root.childNode(withName: "htKDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
