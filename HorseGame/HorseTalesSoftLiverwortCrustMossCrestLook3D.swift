import SceneKit
import UIKit

/// Soft HT SoftLiverwortCrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiverwortCrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTieBlooms(on: root)
        addTieStems(on: root)
        addTieLeaves(on: root)
        addTieBees(on: root)
        addTieDew(on: root)
        addTieGrass(on: root)
        addTieButterfly(on: root)
        addTieStone(on: root)
        addTieSoil(on: root)
        addTieCloth(on: root)
        addTieBase(on: root)
        addTieShadow(on: root)
        polishSoftLiverwortCrustMossCrestMaterials(on: root)
    }

    private static func addTieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiverwortCrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTieStems(on root: SCNNode) {
        if root.childNode(withName: "htTieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiverwortCrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiverwortCrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTieBees(on root: SCNNode) {
        if root.childNode(withName: "htTieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiverwortCrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTieDew(on root: SCNNode) {
        if root.childNode(withName: "htTieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiverwortCrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTieGrass(on root: SCNNode) {
        if root.childNode(withName: "htTieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiverwortCrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiverwortCrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTieStone(on root: SCNNode) {
        if root.childNode(withName: "htTieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiverwortCrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTieSoil(on root: SCNNode) {
        if root.childNode(withName: "htTieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLiverwortCrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTieCloth(on root: SCNNode) {
        if root.childNode(withName: "htTieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLiverwortCrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTieBase(on root: SCNNode) {
        if root.childNode(withName: "htTieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLiverwortCrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTieShadow(on root: SCNNode) {
        if root.childNode(withName: "htTieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTieShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLiverwortCrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiverwortCrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
