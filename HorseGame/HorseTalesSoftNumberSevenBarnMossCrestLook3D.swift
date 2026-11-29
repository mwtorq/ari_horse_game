import SceneKit
import UIKit

/// Soft HT SoftNumberSevenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberSevenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINKBlooms(on: root)
        addINKStems(on: root)
        addINKLeaves(on: root)
        addINKBees(on: root)
        addINKDew(on: root)
        addINKGrass(on: root)
        addINKButterfly(on: root)
        addINKStone(on: root)
        addINKSoil(on: root)
        addINKCloth(on: root)
        addINKBase(on: root)
        addINKShadow(on: root)
        polishSoftNumberSevenBarnMossCrestMaterials(on: root)
    }

    private static func addINKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberSevenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINKStems(on root: SCNNode) {
        if root.childNode(withName: "htINKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberSevenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberSevenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINKBees(on root: SCNNode) {
        if root.childNode(withName: "htINKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberSevenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINKDew(on root: SCNNode) {
        if root.childNode(withName: "htINKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberSevenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINKGrass(on root: SCNNode) {
        if root.childNode(withName: "htINKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberSevenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberSevenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINKStone(on root: SCNNode) {
        if root.childNode(withName: "htINKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberSevenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINKSoil(on root: SCNNode) {
        if root.childNode(withName: "htINKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberSevenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINKCloth(on root: SCNNode) {
        if root.childNode(withName: "htINKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberSevenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINKBase(on root: SCNNode) {
        if root.childNode(withName: "htINKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberSevenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINKShadow(on root: SCNNode) {
        if root.childNode(withName: "htINKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberSevenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberSevenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
