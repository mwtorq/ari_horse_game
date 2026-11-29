import SceneKit
import UIKit

/// Soft HT SoftMossCrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMossCrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSieBlooms(on: root)
        addSieStems(on: root)
        addSieLeaves(on: root)
        addSieBees(on: root)
        addSieDew(on: root)
        addSieGrass(on: root)
        addSieButterfly(on: root)
        addSieStone(on: root)
        addSieSoil(on: root)
        addSieCloth(on: root)
        addSieBase(on: root)
        addSieShadow(on: root)
        polishSoftMossCrustMossCrestMaterials(on: root)
    }

    private static func addSieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMossCrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSieStems(on root: SCNNode) {
        if root.childNode(withName: "htSieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMossCrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMossCrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSieBees(on root: SCNNode) {
        if root.childNode(withName: "htSieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMossCrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSieDew(on root: SCNNode) {
        if root.childNode(withName: "htSieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMossCrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSieGrass(on root: SCNNode) {
        if root.childNode(withName: "htSieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMossCrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMossCrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSieStone(on root: SCNNode) {
        if root.childNode(withName: "htSieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMossCrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSieSoil(on root: SCNNode) {
        if root.childNode(withName: "htSieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMossCrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSieCloth(on root: SCNNode) {
        if root.childNode(withName: "htSieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMossCrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSieBase(on root: SCNNode) {
        if root.childNode(withName: "htSieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMossCrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSieShadow(on root: SCNNode) {
        if root.childNode(withName: "htSieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSieShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMossCrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMossCrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
