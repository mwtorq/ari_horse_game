import SceneKit
import UIKit

/// Soft HT SoftPropagationDomeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPropagationDomeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPKBlooms(on: root)
        addDPKStems(on: root)
        addDPKLeaves(on: root)
        addDPKBees(on: root)
        addDPKDew(on: root)
        addDPKGrass(on: root)
        addDPKButterfly(on: root)
        addDPKStone(on: root)
        addDPKSoil(on: root)
        addDPKCloth(on: root)
        addDPKBase(on: root)
        addDPKShadow(on: root)
        polishSoftPropagationDomeMossCrestMaterials(on: root)
    }

    private static func addDPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPropagationDomeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPKStems(on root: SCNNode) {
        if root.childNode(withName: "htDPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPropagationDomeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPropagationDomeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPKBees(on root: SCNNode) {
        if root.childNode(withName: "htDPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPropagationDomeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPKDew(on root: SCNNode) {
        if root.childNode(withName: "htDPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPropagationDomeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPropagationDomeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPropagationDomeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPKStone(on root: SCNNode) {
        if root.childNode(withName: "htDPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPropagationDomeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropagationDomeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropagationDomeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPKBase(on root: SCNNode) {
        if root.childNode(withName: "htDPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropagationDomeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropagationDomeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPropagationDomeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
