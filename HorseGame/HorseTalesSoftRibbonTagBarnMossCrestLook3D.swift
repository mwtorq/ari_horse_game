import SceneKit
import UIKit

/// Soft HT SoftRibbonTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOCBlooms(on: root)
        addIOCStems(on: root)
        addIOCLeaves(on: root)
        addIOCBees(on: root)
        addIOCDew(on: root)
        addIOCGrass(on: root)
        addIOCButterfly(on: root)
        addIOCStone(on: root)
        addIOCSoil(on: root)
        addIOCCloth(on: root)
        addIOCBase(on: root)
        addIOCShadow(on: root)
        polishSoftRibbonTagBarnMossCrestMaterials(on: root)
    }

    private static func addIOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOCStems(on root: SCNNode) {
        if root.childNode(withName: "htIOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOCBees(on root: SCNNode) {
        if root.childNode(withName: "htIOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOCDew(on root: SCNNode) {
        if root.childNode(withName: "htIOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOCStone(on root: SCNNode) {
        if root.childNode(withName: "htIOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOCBase(on root: SCNNode) {
        if root.childNode(withName: "htIOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
