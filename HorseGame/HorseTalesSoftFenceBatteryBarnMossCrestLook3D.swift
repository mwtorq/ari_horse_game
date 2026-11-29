import SceneKit
import UIKit

/// Soft HT SoftFenceBatteryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceBatteryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWKBlooms(on: root)
        addGWKStems(on: root)
        addGWKLeaves(on: root)
        addGWKBees(on: root)
        addGWKDew(on: root)
        addGWKGrass(on: root)
        addGWKButterfly(on: root)
        addGWKStone(on: root)
        addGWKSoil(on: root)
        addGWKCloth(on: root)
        addGWKBase(on: root)
        addGWKShadow(on: root)
        polishSoftFenceBatteryBarnMossCrestMaterials(on: root)
    }

    private static func addGWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceBatteryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWKStems(on root: SCNNode) {
        if root.childNode(withName: "htGWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceBatteryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceBatteryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWKBees(on root: SCNNode) {
        if root.childNode(withName: "htGWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceBatteryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWKDew(on root: SCNNode) {
        if root.childNode(withName: "htGWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceBatteryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceBatteryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceBatteryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWKStone(on root: SCNNode) {
        if root.childNode(withName: "htGWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceBatteryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceBatteryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceBatteryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWKBase(on root: SCNNode) {
        if root.childNode(withName: "htGWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceBatteryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceBatteryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceBatteryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
