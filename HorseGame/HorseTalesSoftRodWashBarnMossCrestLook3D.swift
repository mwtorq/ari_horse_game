import SceneKit
import UIKit

/// Soft HT SoftRodWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJCBlooms(on: root)
        addKJCStems(on: root)
        addKJCLeaves(on: root)
        addKJCBees(on: root)
        addKJCDew(on: root)
        addKJCGrass(on: root)
        addKJCButterfly(on: root)
        addKJCStone(on: root)
        addKJCSoil(on: root)
        addKJCCloth(on: root)
        addKJCBase(on: root)
        addKJCShadow(on: root)
        polishSoftRodWashBarnMossCrestMaterials(on: root)
    }

    private static func addKJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJCStems(on root: SCNNode) {
        if root.childNode(withName: "htKJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJCBees(on root: SCNNode) {
        if root.childNode(withName: "htKJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJCDew(on root: SCNNode) {
        if root.childNode(withName: "htKJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJCStone(on root: SCNNode) {
        if root.childNode(withName: "htKJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJCBase(on root: SCNNode) {
        if root.childNode(withName: "htKJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
