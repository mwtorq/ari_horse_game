import SceneKit
import UIKit

/// Soft HT SoftCardCatalogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardCatalogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGsiBlooms(on: root)
        addGsiStems(on: root)
        addGsiLeaves(on: root)
        addGsiBees(on: root)
        addGsiDew(on: root)
        addGsiGrass(on: root)
        addGsiButterfly(on: root)
        addGsiStone(on: root)
        addGsiSoil(on: root)
        addGsiCloth(on: root)
        addGsiBase(on: root)
        addGsiShadow(on: root)
        polishSoftCardCatalogMossCrestMaterials(on: root)
    }

    private static func addGsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardCatalogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsiStems(on root: SCNNode) {
        if root.childNode(withName: "htGsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardCatalogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardCatalogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGsiBees(on root: SCNNode) {
        if root.childNode(withName: "htGsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardCatalogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsiDew(on root: SCNNode) {
        if root.childNode(withName: "htGsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardCatalogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardCatalogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardCatalogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsiStone(on root: SCNNode) {
        if root.childNode(withName: "htGsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardCatalogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardCatalogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardCatalogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsiBase(on root: SCNNode) {
        if root.childNode(withName: "htGsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardCatalogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardCatalogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardCatalogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
