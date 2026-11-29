import SceneKit
import UIKit

/// Soft HT SoftSaltShakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltShakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWKBlooms(on: root)
        addDWKStems(on: root)
        addDWKLeaves(on: root)
        addDWKBees(on: root)
        addDWKDew(on: root)
        addDWKGrass(on: root)
        addDWKButterfly(on: root)
        addDWKStone(on: root)
        addDWKSoil(on: root)
        addDWKCloth(on: root)
        addDWKBase(on: root)
        addDWKShadow(on: root)
        polishSoftSaltShakerMossCrestMaterials(on: root)
    }

    private static func addDWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltShakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWKStems(on root: SCNNode) {
        if root.childNode(withName: "htDWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltShakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltShakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWKBees(on root: SCNNode) {
        if root.childNode(withName: "htDWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltShakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWKDew(on root: SCNNode) {
        if root.childNode(withName: "htDWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltShakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltShakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltShakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWKStone(on root: SCNNode) {
        if root.childNode(withName: "htDWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltShakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltShakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltShakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWKBase(on root: SCNNode) {
        if root.childNode(withName: "htDWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltShakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltShakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltShakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
