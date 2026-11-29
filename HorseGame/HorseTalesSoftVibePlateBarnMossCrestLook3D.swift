import SceneKit
import UIKit

/// Soft HT SoftVibePlateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVibePlateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIKBlooms(on: root)
        addGIKStems(on: root)
        addGIKLeaves(on: root)
        addGIKBees(on: root)
        addGIKDew(on: root)
        addGIKGrass(on: root)
        addGIKButterfly(on: root)
        addGIKStone(on: root)
        addGIKSoil(on: root)
        addGIKCloth(on: root)
        addGIKBase(on: root)
        addGIKShadow(on: root)
        polishSoftVibePlateBarnMossCrestMaterials(on: root)
    }

    private static func addGIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVibePlateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIKStems(on root: SCNNode) {
        if root.childNode(withName: "htGIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVibePlateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVibePlateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIKBees(on root: SCNNode) {
        if root.childNode(withName: "htGIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVibePlateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIKDew(on root: SCNNode) {
        if root.childNode(withName: "htGIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVibePlateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVibePlateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVibePlateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIKStone(on root: SCNNode) {
        if root.childNode(withName: "htGIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVibePlateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVibePlateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVibePlateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIKBase(on root: SCNNode) {
        if root.childNode(withName: "htGIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVibePlateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVibePlateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVibePlateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
