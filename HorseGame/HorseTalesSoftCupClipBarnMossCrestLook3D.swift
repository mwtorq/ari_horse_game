import SceneKit
import UIKit

/// Soft HT SoftCupClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDKBlooms(on: root)
        addJDKStems(on: root)
        addJDKLeaves(on: root)
        addJDKBees(on: root)
        addJDKDew(on: root)
        addJDKGrass(on: root)
        addJDKButterfly(on: root)
        addJDKStone(on: root)
        addJDKSoil(on: root)
        addJDKCloth(on: root)
        addJDKBase(on: root)
        addJDKShadow(on: root)
        polishSoftCupClipBarnMossCrestMaterials(on: root)
    }

    private static func addJDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDKStems(on root: SCNNode) {
        if root.childNode(withName: "htJDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDKBees(on root: SCNNode) {
        if root.childNode(withName: "htJDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDKDew(on root: SCNNode) {
        if root.childNode(withName: "htJDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDKStone(on root: SCNNode) {
        if root.childNode(withName: "htJDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDKBase(on root: SCNNode) {
        if root.childNode(withName: "htJDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
