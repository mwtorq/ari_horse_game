import SceneKit
import UIKit

/// Soft HT SoftDentalChartBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalChartBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEKBlooms(on: root)
        addGEKStems(on: root)
        addGEKLeaves(on: root)
        addGEKBees(on: root)
        addGEKDew(on: root)
        addGEKGrass(on: root)
        addGEKButterfly(on: root)
        addGEKStone(on: root)
        addGEKSoil(on: root)
        addGEKCloth(on: root)
        addGEKBase(on: root)
        addGEKShadow(on: root)
        polishSoftDentalChartBarnMossCrestMaterials(on: root)
    }

    private static func addGEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalChartBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEKStems(on root: SCNNode) {
        if root.childNode(withName: "htGEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalChartBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalChartBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEKBees(on root: SCNNode) {
        if root.childNode(withName: "htGEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalChartBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEKDew(on root: SCNNode) {
        if root.childNode(withName: "htGEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalChartBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalChartBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalChartBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEKStone(on root: SCNNode) {
        if root.childNode(withName: "htGEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalChartBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalChartBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalChartBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEKBase(on root: SCNNode) {
        if root.childNode(withName: "htGEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalChartBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDentalChartBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalChartBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
