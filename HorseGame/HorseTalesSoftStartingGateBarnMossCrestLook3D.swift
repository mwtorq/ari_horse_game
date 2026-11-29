import SceneKit
import UIKit

/// Soft HT SoftStartingGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStartingGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIYBlooms(on: root)
        addGIYStems(on: root)
        addGIYLeaves(on: root)
        addGIYBees(on: root)
        addGIYDew(on: root)
        addGIYGrass(on: root)
        addGIYButterfly(on: root)
        addGIYStone(on: root)
        addGIYSoil(on: root)
        addGIYCloth(on: root)
        addGIYBase(on: root)
        addGIYShadow(on: root)
        polishSoftStartingGateBarnMossCrestMaterials(on: root)
    }

    private static func addGIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStartingGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIYStems(on root: SCNNode) {
        if root.childNode(withName: "htGIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStartingGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStartingGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIYBees(on root: SCNNode) {
        if root.childNode(withName: "htGIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStartingGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIYDew(on root: SCNNode) {
        if root.childNode(withName: "htGIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStartingGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStartingGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStartingGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIYStone(on root: SCNNode) {
        if root.childNode(withName: "htGIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStartingGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStartingGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStartingGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIYBase(on root: SCNNode) {
        if root.childNode(withName: "htGIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStartingGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStartingGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStartingGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
