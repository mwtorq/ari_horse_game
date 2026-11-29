import SceneKit
import UIKit

/// Soft HT SoftAviationSnipRMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAviationSnipRMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVKBlooms(on: root)
        addEVKStems(on: root)
        addEVKLeaves(on: root)
        addEVKBees(on: root)
        addEVKDew(on: root)
        addEVKGrass(on: root)
        addEVKButterfly(on: root)
        addEVKStone(on: root)
        addEVKSoil(on: root)
        addEVKCloth(on: root)
        addEVKBase(on: root)
        addEVKShadow(on: root)
        polishSoftAviationSnipRMossCrestMaterials(on: root)
    }

    private static func addEVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAviationSnipRMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVKStems(on root: SCNNode) {
        if root.childNode(withName: "htEVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAviationSnipRMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAviationSnipRMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVKBees(on root: SCNNode) {
        if root.childNode(withName: "htEVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAviationSnipRMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVKDew(on root: SCNNode) {
        if root.childNode(withName: "htEVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAviationSnipRMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAviationSnipRMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAviationSnipRMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVKStone(on root: SCNNode) {
        if root.childNode(withName: "htEVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAviationSnipRMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAviationSnipRMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAviationSnipRMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVKBase(on root: SCNNode) {
        if root.childNode(withName: "htEVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAviationSnipRMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAviationSnipRMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAviationSnipRMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
