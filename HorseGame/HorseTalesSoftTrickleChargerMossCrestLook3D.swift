import SceneKit
import UIKit

/// Soft HT SoftTrickleChargerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrickleChargerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDKBlooms(on: root)
        addEDKStems(on: root)
        addEDKLeaves(on: root)
        addEDKBees(on: root)
        addEDKDew(on: root)
        addEDKGrass(on: root)
        addEDKButterfly(on: root)
        addEDKStone(on: root)
        addEDKSoil(on: root)
        addEDKCloth(on: root)
        addEDKBase(on: root)
        addEDKShadow(on: root)
        polishSoftTrickleChargerMossCrestMaterials(on: root)
    }

    private static func addEDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrickleChargerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDKStems(on root: SCNNode) {
        if root.childNode(withName: "htEDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrickleChargerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrickleChargerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDKBees(on root: SCNNode) {
        if root.childNode(withName: "htEDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrickleChargerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDKDew(on root: SCNNode) {
        if root.childNode(withName: "htEDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrickleChargerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrickleChargerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrickleChargerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDKStone(on root: SCNNode) {
        if root.childNode(withName: "htEDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrickleChargerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrickleChargerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrickleChargerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDKBase(on root: SCNNode) {
        if root.childNode(withName: "htEDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrickleChargerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrickleChargerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrickleChargerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
