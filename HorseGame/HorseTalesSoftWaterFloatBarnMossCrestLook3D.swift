import SceneKit
import UIKit

/// Soft HT SoftWaterFloatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterFloatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWMBlooms(on: root)
        addGWMStems(on: root)
        addGWMLeaves(on: root)
        addGWMBees(on: root)
        addGWMDew(on: root)
        addGWMGrass(on: root)
        addGWMButterfly(on: root)
        addGWMStone(on: root)
        addGWMSoil(on: root)
        addGWMCloth(on: root)
        addGWMBase(on: root)
        addGWMShadow(on: root)
        polishSoftWaterFloatBarnMossCrestMaterials(on: root)
    }

    private static func addGWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterFloatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWMStems(on root: SCNNode) {
        if root.childNode(withName: "htGWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterFloatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterFloatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWMBees(on root: SCNNode) {
        if root.childNode(withName: "htGWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterFloatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWMDew(on root: SCNNode) {
        if root.childNode(withName: "htGWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterFloatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterFloatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterFloatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWMStone(on root: SCNNode) {
        if root.childNode(withName: "htGWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterFloatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFloatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFloatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWMBase(on root: SCNNode) {
        if root.childNode(withName: "htGWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFloatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFloatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterFloatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
