import SceneKit
import UIKit

/// Soft HT SoftPonchoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonchoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIieBlooms(on: root)
        addIieStems(on: root)
        addIieLeaves(on: root)
        addIieBees(on: root)
        addIieDew(on: root)
        addIieGrass(on: root)
        addIieButterfly(on: root)
        addIieStone(on: root)
        addIieSoil(on: root)
        addIieCloth(on: root)
        addIieBase(on: root)
        addIieShadow(on: root)
        polishSoftPonchoMossCrestMaterials(on: root)
    }

    private static func addIieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonchoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIieStems(on root: SCNNode) {
        if root.childNode(withName: "htIieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonchoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonchoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIieBees(on root: SCNNode) {
        if root.childNode(withName: "htIieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonchoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIieDew(on root: SCNNode) {
        if root.childNode(withName: "htIieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonchoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIieGrass(on root: SCNNode) {
        if root.childNode(withName: "htIieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonchoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonchoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIieStone(on root: SCNNode) {
        if root.childNode(withName: "htIieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonchoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIieSoil(on root: SCNNode) {
        if root.childNode(withName: "htIieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonchoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIieCloth(on root: SCNNode) {
        if root.childNode(withName: "htIieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonchoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIieBase(on root: SCNNode) {
        if root.childNode(withName: "htIieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonchoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIieShadow(on root: SCNNode) {
        if root.childNode(withName: "htIieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIieShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPonchoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonchoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
