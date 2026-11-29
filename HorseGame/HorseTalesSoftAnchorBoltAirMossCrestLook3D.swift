import SceneKit
import UIKit

/// Soft HT SoftAnchorBoltAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnchorBoltAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMKBlooms(on: root)
        addEMKStems(on: root)
        addEMKLeaves(on: root)
        addEMKBees(on: root)
        addEMKDew(on: root)
        addEMKGrass(on: root)
        addEMKButterfly(on: root)
        addEMKStone(on: root)
        addEMKSoil(on: root)
        addEMKCloth(on: root)
        addEMKBase(on: root)
        addEMKShadow(on: root)
        polishSoftAnchorBoltAirMossCrestMaterials(on: root)
    }

    private static func addEMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnchorBoltAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMKStems(on root: SCNNode) {
        if root.childNode(withName: "htEMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnchorBoltAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnchorBoltAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMKBees(on root: SCNNode) {
        if root.childNode(withName: "htEMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnchorBoltAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMKDew(on root: SCNNode) {
        if root.childNode(withName: "htEMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnchorBoltAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnchorBoltAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnchorBoltAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMKStone(on root: SCNNode) {
        if root.childNode(withName: "htEMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnchorBoltAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnchorBoltAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnchorBoltAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMKBase(on root: SCNNode) {
        if root.childNode(withName: "htEMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnchorBoltAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnchorBoltAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnchorBoltAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
