import SceneKit
import UIKit

/// Soft HT SoftFenceHingeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceHingeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVKBlooms(on: root)
        addGVKStems(on: root)
        addGVKLeaves(on: root)
        addGVKBees(on: root)
        addGVKDew(on: root)
        addGVKGrass(on: root)
        addGVKButterfly(on: root)
        addGVKStone(on: root)
        addGVKSoil(on: root)
        addGVKCloth(on: root)
        addGVKBase(on: root)
        addGVKShadow(on: root)
        polishSoftFenceHingeBarnMossCrestMaterials(on: root)
    }

    private static func addGVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceHingeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVKStems(on root: SCNNode) {
        if root.childNode(withName: "htGVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceHingeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceHingeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVKBees(on root: SCNNode) {
        if root.childNode(withName: "htGVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceHingeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVKDew(on root: SCNNode) {
        if root.childNode(withName: "htGVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceHingeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceHingeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceHingeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVKStone(on root: SCNNode) {
        if root.childNode(withName: "htGVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceHingeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceHingeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceHingeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVKBase(on root: SCNNode) {
        if root.childNode(withName: "htGVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceHingeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceHingeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceHingeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
