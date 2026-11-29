import SceneKit
import UIKit

/// Soft HT SoftTackShopMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAKBlooms(on: root)
        addHAKStems(on: root)
        addHAKLeaves(on: root)
        addHAKBees(on: root)
        addHAKDew(on: root)
        addHAKGrass(on: root)
        addHAKButterfly(on: root)
        addHAKStone(on: root)
        addHAKSoil(on: root)
        addHAKCloth(on: root)
        addHAKBase(on: root)
        addHAKShadow(on: root)
        polishSoftTackShopMirrorMossCrestMaterials(on: root)
    }

    private static func addHAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAKStems(on root: SCNNode) {
        if root.childNode(withName: "htHAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAKBees(on root: SCNNode) {
        if root.childNode(withName: "htHAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAKDew(on root: SCNNode) {
        if root.childNode(withName: "htHAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAKStone(on root: SCNNode) {
        if root.childNode(withName: "htHAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAKBase(on root: SCNNode) {
        if root.childNode(withName: "htHAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
