import SceneKit
import UIKit

/// Soft HT SoftFenceTPostBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceTPostBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVNBlooms(on: root)
        addGVNStems(on: root)
        addGVNLeaves(on: root)
        addGVNBees(on: root)
        addGVNDew(on: root)
        addGVNGrass(on: root)
        addGVNButterfly(on: root)
        addGVNStone(on: root)
        addGVNSoil(on: root)
        addGVNCloth(on: root)
        addGVNBase(on: root)
        addGVNShadow(on: root)
        polishSoftFenceTPostBarnMossCrestMaterials(on: root)
    }

    private static func addGVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceTPostBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVNStems(on root: SCNNode) {
        if root.childNode(withName: "htGVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceTPostBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceTPostBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVNBees(on root: SCNNode) {
        if root.childNode(withName: "htGVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceTPostBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVNDew(on root: SCNNode) {
        if root.childNode(withName: "htGVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceTPostBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceTPostBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceTPostBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVNStone(on root: SCNNode) {
        if root.childNode(withName: "htGVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceTPostBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTPostBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTPostBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVNBase(on root: SCNNode) {
        if root.childNode(withName: "htGVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTPostBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTPostBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceTPostBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
