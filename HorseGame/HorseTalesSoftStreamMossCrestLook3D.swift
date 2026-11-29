import SceneKit
import UIKit

/// Soft HT SoftStreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStmBlooms(on: root)
        addStmStems(on: root)
        addStmLeaves(on: root)
        addStmBees(on: root)
        addStmDew(on: root)
        addStmGrass(on: root)
        addStmButterfly(on: root)
        addStmStone(on: root)
        addStmSoil(on: root)
        addStmCloth(on: root)
        addStmBase(on: root)
        addStmShadow(on: root)
        polishSoftStreamMossCrestMaterials(on: root)
    }

    private static func addStmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStmStems(on root: SCNNode) {
        if root.childNode(withName: "htStmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStmBees(on root: SCNNode) {
        if root.childNode(withName: "htStmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStmDew(on root: SCNNode) {
        if root.childNode(withName: "htStmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStmGrass(on root: SCNNode) {
        if root.childNode(withName: "htStmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStmStone(on root: SCNNode) {
        if root.childNode(withName: "htStmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStmSoil(on root: SCNNode) {
        if root.childNode(withName: "htStmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStmCloth(on root: SCNNode) {
        if root.childNode(withName: "htStmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStmBase(on root: SCNNode) {
        if root.childNode(withName: "htStmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStmShadow(on root: SCNNode) {
        if root.childNode(withName: "htStmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
