import SceneKit
import UIKit

/// Soft HT SoftCrabappleRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrabappleRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKKBlooms(on: root)
        addAKKStems(on: root)
        addAKKLeaves(on: root)
        addAKKBees(on: root)
        addAKKDew(on: root)
        addAKKGrass(on: root)
        addAKKButterfly(on: root)
        addAKKStone(on: root)
        addAKKSoil(on: root)
        addAKKCloth(on: root)
        addAKKBase(on: root)
        addAKKShadow(on: root)
        polishSoftCrabappleRowMossCrestMaterials(on: root)
    }

    private static func addAKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrabappleRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKKStems(on root: SCNNode) {
        if root.childNode(withName: "htAKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrabappleRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrabappleRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKKBees(on root: SCNNode) {
        if root.childNode(withName: "htAKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrabappleRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKKDew(on root: SCNNode) {
        if root.childNode(withName: "htAKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrabappleRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrabappleRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrabappleRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKKStone(on root: SCNNode) {
        if root.childNode(withName: "htAKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrabappleRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKKBase(on root: SCNNode) {
        if root.childNode(withName: "htAKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrabappleRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
