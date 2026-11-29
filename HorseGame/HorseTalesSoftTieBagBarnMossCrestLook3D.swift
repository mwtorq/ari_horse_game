import SceneKit
import UIKit

/// Soft HT SoftTieBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILKBlooms(on: root)
        addILKStems(on: root)
        addILKLeaves(on: root)
        addILKBees(on: root)
        addILKDew(on: root)
        addILKGrass(on: root)
        addILKButterfly(on: root)
        addILKStone(on: root)
        addILKSoil(on: root)
        addILKCloth(on: root)
        addILKBase(on: root)
        addILKShadow(on: root)
        polishSoftTieBagBarnMossCrestMaterials(on: root)
    }

    private static func addILKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILKStems(on root: SCNNode) {
        if root.childNode(withName: "htILKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILKBees(on root: SCNNode) {
        if root.childNode(withName: "htILKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILKDew(on root: SCNNode) {
        if root.childNode(withName: "htILKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILKGrass(on root: SCNNode) {
        if root.childNode(withName: "htILKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILKStone(on root: SCNNode) {
        if root.childNode(withName: "htILKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILKSoil(on root: SCNNode) {
        if root.childNode(withName: "htILKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILKCloth(on root: SCNNode) {
        if root.childNode(withName: "htILKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILKBase(on root: SCNNode) {
        if root.childNode(withName: "htILKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILKShadow(on root: SCNNode) {
        if root.childNode(withName: "htILKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
