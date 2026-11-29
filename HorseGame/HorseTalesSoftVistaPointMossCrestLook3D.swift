import SceneKit
import UIKit

/// Soft HT SoftVistaPointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVistaPointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbmBlooms(on: root)
        addGbmStems(on: root)
        addGbmLeaves(on: root)
        addGbmBees(on: root)
        addGbmDew(on: root)
        addGbmGrass(on: root)
        addGbmButterfly(on: root)
        addGbmStone(on: root)
        addGbmSoil(on: root)
        addGbmCloth(on: root)
        addGbmBase(on: root)
        addGbmShadow(on: root)
        polishSoftVistaPointMossCrestMaterials(on: root)
    }

    private static func addGbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVistaPointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbmStems(on root: SCNNode) {
        if root.childNode(withName: "htGbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVistaPointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVistaPointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbmBees(on root: SCNNode) {
        if root.childNode(withName: "htGbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVistaPointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbmDew(on root: SCNNode) {
        if root.childNode(withName: "htGbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVistaPointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVistaPointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVistaPointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbmStone(on root: SCNNode) {
        if root.childNode(withName: "htGbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVistaPointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVistaPointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVistaPointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbmBase(on root: SCNNode) {
        if root.childNode(withName: "htGbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVistaPointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVistaPointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVistaPointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
