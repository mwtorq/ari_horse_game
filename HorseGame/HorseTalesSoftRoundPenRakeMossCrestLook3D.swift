import SceneKit
import UIKit

/// Soft HT SoftRoundPenRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBUBlooms(on: root)
        addHBUStems(on: root)
        addHBULeaves(on: root)
        addHBUBees(on: root)
        addHBUDew(on: root)
        addHBUGrass(on: root)
        addHBUButterfly(on: root)
        addHBUStone(on: root)
        addHBUSoil(on: root)
        addHBUCloth(on: root)
        addHBUBase(on: root)
        addHBUShadow(on: root)
        polishSoftRoundPenRakeMossCrestMaterials(on: root)
    }

    private static func addHBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBUStems(on root: SCNNode) {
        if root.childNode(withName: "htHBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBUBees(on root: SCNNode) {
        if root.childNode(withName: "htHBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBUDew(on root: SCNNode) {
        if root.childNode(withName: "htHBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBUStone(on root: SCNNode) {
        if root.childNode(withName: "htHBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBUBase(on root: SCNNode) {
        if root.childNode(withName: "htHBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
