import SceneKit
import UIKit

/// Soft HT SoftRimGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHCBlooms(on: root)
        addKHCStems(on: root)
        addKHCLeaves(on: root)
        addKHCBees(on: root)
        addKHCDew(on: root)
        addKHCGrass(on: root)
        addKHCButterfly(on: root)
        addKHCStone(on: root)
        addKHCSoil(on: root)
        addKHCCloth(on: root)
        addKHCBase(on: root)
        addKHCShadow(on: root)
        polishSoftRimGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHCStems(on root: SCNNode) {
        if root.childNode(withName: "htKHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHCBees(on root: SCNNode) {
        if root.childNode(withName: "htKHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHCDew(on root: SCNNode) {
        if root.childNode(withName: "htKHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHCStone(on root: SCNNode) {
        if root.childNode(withName: "htKHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHCBase(on root: SCNNode) {
        if root.childNode(withName: "htKHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
