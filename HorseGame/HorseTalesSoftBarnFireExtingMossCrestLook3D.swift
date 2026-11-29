import SceneKit
import UIKit

/// Soft HT SoftBarnFireExtingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFireExtingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPKBlooms(on: root)
        addGPKStems(on: root)
        addGPKLeaves(on: root)
        addGPKBees(on: root)
        addGPKDew(on: root)
        addGPKGrass(on: root)
        addGPKButterfly(on: root)
        addGPKStone(on: root)
        addGPKSoil(on: root)
        addGPKCloth(on: root)
        addGPKBase(on: root)
        addGPKShadow(on: root)
        polishSoftBarnFireExtingMossCrestMaterials(on: root)
    }

    private static func addGPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFireExtingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPKStems(on root: SCNNode) {
        if root.childNode(withName: "htGPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFireExtingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFireExtingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPKBees(on root: SCNNode) {
        if root.childNode(withName: "htGPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFireExtingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPKDew(on root: SCNNode) {
        if root.childNode(withName: "htGPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFireExtingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFireExtingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFireExtingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPKStone(on root: SCNNode) {
        if root.childNode(withName: "htGPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFireExtingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFireExtingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFireExtingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPKBase(on root: SCNNode) {
        if root.childNode(withName: "htGPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFireExtingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFireExtingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFireExtingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
