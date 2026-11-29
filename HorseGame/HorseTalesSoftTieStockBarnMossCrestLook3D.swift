import SceneKit
import UIKit

/// Soft HT SoftTieStockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieStockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILCBlooms(on: root)
        addILCStems(on: root)
        addILCLeaves(on: root)
        addILCBees(on: root)
        addILCDew(on: root)
        addILCGrass(on: root)
        addILCButterfly(on: root)
        addILCStone(on: root)
        addILCSoil(on: root)
        addILCCloth(on: root)
        addILCBase(on: root)
        addILCShadow(on: root)
        polishSoftTieStockBarnMossCrestMaterials(on: root)
    }

    private static func addILCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieStockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILCStems(on root: SCNNode) {
        if root.childNode(withName: "htILCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieStockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieStockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILCBees(on root: SCNNode) {
        if root.childNode(withName: "htILCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieStockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILCDew(on root: SCNNode) {
        if root.childNode(withName: "htILCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieStockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILCGrass(on root: SCNNode) {
        if root.childNode(withName: "htILCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieStockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieStockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILCStone(on root: SCNNode) {
        if root.childNode(withName: "htILCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieStockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILCSoil(on root: SCNNode) {
        if root.childNode(withName: "htILCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieStockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILCCloth(on root: SCNNode) {
        if root.childNode(withName: "htILCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieStockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILCBase(on root: SCNNode) {
        if root.childNode(withName: "htILCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieStockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILCShadow(on root: SCNNode) {
        if root.childNode(withName: "htILCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieStockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieStockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
