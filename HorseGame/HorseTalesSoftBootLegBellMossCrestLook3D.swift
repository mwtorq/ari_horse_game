import SceneKit
import UIKit

/// Soft HT SoftBootLegBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSUBlooms(on: root)
        addHSUStems(on: root)
        addHSULeaves(on: root)
        addHSUBees(on: root)
        addHSUDew(on: root)
        addHSUGrass(on: root)
        addHSUButterfly(on: root)
        addHSUStone(on: root)
        addHSUSoil(on: root)
        addHSUCloth(on: root)
        addHSUBase(on: root)
        addHSUShadow(on: root)
        polishSoftBootLegBellMossCrestMaterials(on: root)
    }

    private static func addHSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSUStems(on root: SCNNode) {
        if root.childNode(withName: "htHSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSUBees(on root: SCNNode) {
        if root.childNode(withName: "htHSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSUDew(on root: SCNNode) {
        if root.childNode(withName: "htHSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSUStone(on root: SCNNode) {
        if root.childNode(withName: "htHSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSUBase(on root: SCNNode) {
        if root.childNode(withName: "htHSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
