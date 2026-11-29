import SceneKit
import UIKit

/// Soft HT SoftVBlockPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVBlockPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFKBlooms(on: root)
        addEFKStems(on: root)
        addEFKLeaves(on: root)
        addEFKBees(on: root)
        addEFKDew(on: root)
        addEFKGrass(on: root)
        addEFKButterfly(on: root)
        addEFKStone(on: root)
        addEFKSoil(on: root)
        addEFKCloth(on: root)
        addEFKBase(on: root)
        addEFKShadow(on: root)
        polishSoftVBlockPairMossCrestMaterials(on: root)
    }

    private static func addEFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVBlockPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFKStems(on root: SCNNode) {
        if root.childNode(withName: "htEFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVBlockPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVBlockPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFKBees(on root: SCNNode) {
        if root.childNode(withName: "htEFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVBlockPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFKDew(on root: SCNNode) {
        if root.childNode(withName: "htEFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVBlockPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVBlockPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVBlockPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFKStone(on root: SCNNode) {
        if root.childNode(withName: "htEFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVBlockPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVBlockPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVBlockPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFKBase(on root: SCNNode) {
        if root.childNode(withName: "htEFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVBlockPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVBlockPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVBlockPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
