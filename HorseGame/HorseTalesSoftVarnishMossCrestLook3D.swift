import SceneKit
import UIKit

/// Soft HT SoftVarnishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVarnishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUieBlooms(on: root)
        addUieStems(on: root)
        addUieLeaves(on: root)
        addUieBees(on: root)
        addUieDew(on: root)
        addUieGrass(on: root)
        addUieButterfly(on: root)
        addUieStone(on: root)
        addUieSoil(on: root)
        addUieCloth(on: root)
        addUieBase(on: root)
        addUieShadow(on: root)
        polishSoftVarnishMossCrestMaterials(on: root)
    }

    private static func addUieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVarnishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUieStems(on root: SCNNode) {
        if root.childNode(withName: "htUieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVarnishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVarnishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUieBees(on root: SCNNode) {
        if root.childNode(withName: "htUieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVarnishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUieDew(on root: SCNNode) {
        if root.childNode(withName: "htUieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVarnishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUieGrass(on root: SCNNode) {
        if root.childNode(withName: "htUieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVarnishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVarnishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUieStone(on root: SCNNode) {
        if root.childNode(withName: "htUieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVarnishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUieSoil(on root: SCNNode) {
        if root.childNode(withName: "htUieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVarnishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUieCloth(on root: SCNNode) {
        if root.childNode(withName: "htUieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVarnishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUieBase(on root: SCNNode) {
        if root.childNode(withName: "htUieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVarnishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUieShadow(on root: SCNNode) {
        if root.childNode(withName: "htUieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUieShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVarnishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVarnishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
