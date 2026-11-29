import SceneKit
import UIKit

/// Soft HT SoftFlagpoleBaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagpoleBaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQaeBlooms(on: root)
        addQaeStems(on: root)
        addQaeLeaves(on: root)
        addQaeBees(on: root)
        addQaeDew(on: root)
        addQaeGrass(on: root)
        addQaeButterfly(on: root)
        addQaeStone(on: root)
        addQaeSoil(on: root)
        addQaeCloth(on: root)
        addQaeBase(on: root)
        addQaeShadow(on: root)
        polishSoftFlagpoleBaseMossCrestMaterials(on: root)
    }

    private static func addQaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagpoleBaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaeStems(on root: SCNNode) {
        if root.childNode(withName: "htQaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagpoleBaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagpoleBaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQaeBees(on root: SCNNode) {
        if root.childNode(withName: "htQaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagpoleBaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaeDew(on root: SCNNode) {
        if root.childNode(withName: "htQaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagpoleBaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htQaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagpoleBaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagpoleBaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQaeStone(on root: SCNNode) {
        if root.childNode(withName: "htQaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagpoleBaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htQaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagpoleBaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htQaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagpoleBaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaeBase(on root: SCNNode) {
        if root.childNode(withName: "htQaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagpoleBaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htQaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQaeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagpoleBaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagpoleBaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
