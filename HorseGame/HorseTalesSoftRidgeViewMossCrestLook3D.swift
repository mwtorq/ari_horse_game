import SceneKit
import UIKit

/// Soft HT SoftRidgeViewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidgeViewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbmBlooms(on: root)
        addXbmStems(on: root)
        addXbmLeaves(on: root)
        addXbmBees(on: root)
        addXbmDew(on: root)
        addXbmGrass(on: root)
        addXbmButterfly(on: root)
        addXbmStone(on: root)
        addXbmSoil(on: root)
        addXbmCloth(on: root)
        addXbmBase(on: root)
        addXbmShadow(on: root)
        polishSoftRidgeViewMossCrestMaterials(on: root)
    }

    private static func addXbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidgeViewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbmStems(on root: SCNNode) {
        if root.childNode(withName: "htXbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidgeViewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidgeViewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbmBees(on root: SCNNode) {
        if root.childNode(withName: "htXbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidgeViewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbmDew(on root: SCNNode) {
        if root.childNode(withName: "htXbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidgeViewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidgeViewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidgeViewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbmStone(on root: SCNNode) {
        if root.childNode(withName: "htXbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidgeViewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRidgeViewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRidgeViewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbmBase(on root: SCNNode) {
        if root.childNode(withName: "htXbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRidgeViewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbmShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRidgeViewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidgeViewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
