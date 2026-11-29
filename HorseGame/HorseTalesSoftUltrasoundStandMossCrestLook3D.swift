import SceneKit
import UIKit

/// Soft HT SoftUltrasoundStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUltrasoundStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGUBlooms(on: root)
        addGGUStems(on: root)
        addGGULeaves(on: root)
        addGGUBees(on: root)
        addGGUDew(on: root)
        addGGUGrass(on: root)
        addGGUButterfly(on: root)
        addGGUStone(on: root)
        addGGUSoil(on: root)
        addGGUCloth(on: root)
        addGGUBase(on: root)
        addGGUShadow(on: root)
        polishSoftUltrasoundStandMossCrestMaterials(on: root)
    }

    private static func addGGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softUltrasoundStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGUStems(on root: SCNNode) {
        if root.childNode(withName: "htGGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softUltrasoundStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softUltrasoundStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGUBees(on root: SCNNode) {
        if root.childNode(withName: "htGGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softUltrasoundStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGUDew(on root: SCNNode) {
        if root.childNode(withName: "htGGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softUltrasoundStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softUltrasoundStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softUltrasoundStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGUStone(on root: SCNNode) {
        if root.childNode(withName: "htGGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softUltrasoundStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softUltrasoundStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softUltrasoundStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGUBase(on root: SCNNode) {
        if root.childNode(withName: "htGGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softUltrasoundStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softUltrasoundStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUltrasoundStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
