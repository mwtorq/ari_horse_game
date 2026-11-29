import SceneKit
import UIKit

/// Soft HT SoftSaltpanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltpanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAieBlooms(on: root)
        addAieStems(on: root)
        addAieLeaves(on: root)
        addAieBees(on: root)
        addAieDew(on: root)
        addAieGrass(on: root)
        addAieButterfly(on: root)
        addAieStone(on: root)
        addAieSoil(on: root)
        addAieCloth(on: root)
        addAieBase(on: root)
        addAieShadow(on: root)
        polishSoftSaltpanMossCrestMaterials(on: root)
    }

    private static func addAieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltpanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAieStems(on root: SCNNode) {
        if root.childNode(withName: "htAieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltpanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltpanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAieBees(on root: SCNNode) {
        if root.childNode(withName: "htAieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltpanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAieDew(on root: SCNNode) {
        if root.childNode(withName: "htAieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltpanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAieGrass(on root: SCNNode) {
        if root.childNode(withName: "htAieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltpanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltpanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAieStone(on root: SCNNode) {
        if root.childNode(withName: "htAieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltpanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAieSoil(on root: SCNNode) {
        if root.childNode(withName: "htAieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltpanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAieCloth(on root: SCNNode) {
        if root.childNode(withName: "htAieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltpanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAieBase(on root: SCNNode) {
        if root.childNode(withName: "htAieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltpanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAieShadow(on root: SCNNode) {
        if root.childNode(withName: "htAieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAieShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltpanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltpanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
