import SceneKit
import UIKit

/// Soft HT SoftWisteriaVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWisteriaVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOKBlooms(on: root)
        addAOKStems(on: root)
        addAOKLeaves(on: root)
        addAOKBees(on: root)
        addAOKDew(on: root)
        addAOKGrass(on: root)
        addAOKButterfly(on: root)
        addAOKStone(on: root)
        addAOKSoil(on: root)
        addAOKCloth(on: root)
        addAOKBase(on: root)
        addAOKShadow(on: root)
        polishSoftWisteriaVineMossCrestMaterials(on: root)
    }

    private static func addAOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWisteriaVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOKStems(on root: SCNNode) {
        if root.childNode(withName: "htAOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWisteriaVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWisteriaVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOKBees(on root: SCNNode) {
        if root.childNode(withName: "htAOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWisteriaVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOKDew(on root: SCNNode) {
        if root.childNode(withName: "htAOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWisteriaVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWisteriaVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWisteriaVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOKStone(on root: SCNNode) {
        if root.childNode(withName: "htAOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWisteriaVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWisteriaVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWisteriaVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOKBase(on root: SCNNode) {
        if root.childNode(withName: "htAOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWisteriaVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWisteriaVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWisteriaVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
