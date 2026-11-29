import SceneKit
import UIKit

/// Soft HT SoftStallChartShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallChartShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBMBlooms(on: root)
        addGBMStems(on: root)
        addGBMLeaves(on: root)
        addGBMBees(on: root)
        addGBMDew(on: root)
        addGBMGrass(on: root)
        addGBMButterfly(on: root)
        addGBMStone(on: root)
        addGBMSoil(on: root)
        addGBMCloth(on: root)
        addGBMBase(on: root)
        addGBMShadow(on: root)
        polishSoftStallChartShowMossCrestMaterials(on: root)
    }

    private static func addGBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallChartShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBMStems(on root: SCNNode) {
        if root.childNode(withName: "htGBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallChartShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallChartShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBMBees(on root: SCNNode) {
        if root.childNode(withName: "htGBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallChartShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBMDew(on root: SCNNode) {
        if root.childNode(withName: "htGBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallChartShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallChartShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallChartShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBMStone(on root: SCNNode) {
        if root.childNode(withName: "htGBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallChartShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallChartShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallChartShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBMBase(on root: SCNNode) {
        if root.childNode(withName: "htGBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallChartShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallChartShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallChartShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
