import SceneKit
import UIKit

/// Soft HT SoftTrailCairnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailCairnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbmBlooms(on: root)
        addUbmStems(on: root)
        addUbmLeaves(on: root)
        addUbmBees(on: root)
        addUbmDew(on: root)
        addUbmGrass(on: root)
        addUbmButterfly(on: root)
        addUbmStone(on: root)
        addUbmSoil(on: root)
        addUbmCloth(on: root)
        addUbmBase(on: root)
        addUbmShadow(on: root)
        polishSoftTrailCairnMossCrestMaterials(on: root)
    }

    private static func addUbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailCairnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbmStems(on root: SCNNode) {
        if root.childNode(withName: "htUbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailCairnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailCairnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbmBees(on root: SCNNode) {
        if root.childNode(withName: "htUbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailCairnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbmDew(on root: SCNNode) {
        if root.childNode(withName: "htUbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailCairnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailCairnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailCairnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbmStone(on root: SCNNode) {
        if root.childNode(withName: "htUbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailCairnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailCairnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailCairnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbmBase(on root: SCNNode) {
        if root.childNode(withName: "htUbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailCairnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailCairnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailCairnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
