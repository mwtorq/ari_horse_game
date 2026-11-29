import SceneKit
import UIKit

/// Soft HT SoftDawnChorusBirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDawnChorusBirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIhuBlooms(on: root)
        addIhuStems(on: root)
        addIhuLeaves(on: root)
        addIhuBees(on: root)
        addIhuDew(on: root)
        addIhuGrass(on: root)
        addIhuButterfly(on: root)
        addIhuStone(on: root)
        addIhuSoil(on: root)
        addIhuCloth(on: root)
        addIhuBase(on: root)
        addIhuShadow(on: root)
        polishSoftDawnChorusBirdMossCrestMaterials(on: root)
    }

    private static func addIhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDawnChorusBirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhuStems(on root: SCNNode) {
        if root.childNode(withName: "htIhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDawnChorusBirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDawnChorusBirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIhuBees(on root: SCNNode) {
        if root.childNode(withName: "htIhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDawnChorusBirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhuDew(on root: SCNNode) {
        if root.childNode(withName: "htIhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDawnChorusBirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htIhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDawnChorusBirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDawnChorusBirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhuStone(on root: SCNNode) {
        if root.childNode(withName: "htIhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDawnChorusBirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htIhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDawnChorusBirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htIhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDawnChorusBirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhuBase(on root: SCNNode) {
        if root.childNode(withName: "htIhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDawnChorusBirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htIhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDawnChorusBirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDawnChorusBirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
