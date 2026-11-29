import SceneKit
import UIKit

/// Soft HT SoftWaterWasherBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterWasherBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXKBlooms(on: root)
        addGXKStems(on: root)
        addGXKLeaves(on: root)
        addGXKBees(on: root)
        addGXKDew(on: root)
        addGXKGrass(on: root)
        addGXKButterfly(on: root)
        addGXKStone(on: root)
        addGXKSoil(on: root)
        addGXKCloth(on: root)
        addGXKBase(on: root)
        addGXKShadow(on: root)
        polishSoftWaterWasherBarnMossCrestMaterials(on: root)
    }

    private static func addGXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterWasherBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXKStems(on root: SCNNode) {
        if root.childNode(withName: "htGXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterWasherBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterWasherBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXKBees(on root: SCNNode) {
        if root.childNode(withName: "htGXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterWasherBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXKDew(on root: SCNNode) {
        if root.childNode(withName: "htGXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterWasherBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterWasherBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterWasherBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXKStone(on root: SCNNode) {
        if root.childNode(withName: "htGXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterWasherBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterWasherBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterWasherBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXKBase(on root: SCNNode) {
        if root.childNode(withName: "htGXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterWasherBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterWasherBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterWasherBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
