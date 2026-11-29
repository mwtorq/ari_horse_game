import SceneKit
import UIKit

/// Soft HT SoftGirthJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVKBlooms(on: root)
        addHVKStems(on: root)
        addHVKLeaves(on: root)
        addHVKBees(on: root)
        addHVKDew(on: root)
        addHVKGrass(on: root)
        addHVKButterfly(on: root)
        addHVKStone(on: root)
        addHVKSoil(on: root)
        addHVKCloth(on: root)
        addHVKBase(on: root)
        addHVKShadow(on: root)
        polishSoftGirthJumpMossCrestMaterials(on: root)
    }

    private static func addHVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVKStems(on root: SCNNode) {
        if root.childNode(withName: "htHVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVKBees(on root: SCNNode) {
        if root.childNode(withName: "htHVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVKDew(on root: SCNNode) {
        if root.childNode(withName: "htHVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVKStone(on root: SCNNode) {
        if root.childNode(withName: "htHVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVKBase(on root: SCNNode) {
        if root.childNode(withName: "htHVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
