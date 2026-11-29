import SceneKit
import UIKit

/// Soft HT SoftBuckleGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOMBlooms(on: root)
        addKOMStems(on: root)
        addKOMLeaves(on: root)
        addKOMBees(on: root)
        addKOMDew(on: root)
        addKOMGrass(on: root)
        addKOMButterfly(on: root)
        addKOMStone(on: root)
        addKOMSoil(on: root)
        addKOMCloth(on: root)
        addKOMBase(on: root)
        addKOMShadow(on: root)
        polishSoftBuckleGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOMStems(on root: SCNNode) {
        if root.childNode(withName: "htKOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOMBees(on root: SCNNode) {
        if root.childNode(withName: "htKOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOMDew(on root: SCNNode) {
        if root.childNode(withName: "htKOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOMStone(on root: SCNNode) {
        if root.childNode(withName: "htKOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOMBase(on root: SCNNode) {
        if root.childNode(withName: "htKOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
