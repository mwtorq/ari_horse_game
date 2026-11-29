import SceneKit
import UIKit

/// Soft HT SoftGloveRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNUBlooms(on: root)
        addGNUStems(on: root)
        addGNULeaves(on: root)
        addGNUBees(on: root)
        addGNUDew(on: root)
        addGNUGrass(on: root)
        addGNUButterfly(on: root)
        addGNUStone(on: root)
        addGNUSoil(on: root)
        addGNUCloth(on: root)
        addGNUBase(on: root)
        addGNUShadow(on: root)
        polishSoftGloveRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNUStems(on root: SCNNode) {
        if root.childNode(withName: "htGNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNUBees(on root: SCNNode) {
        if root.childNode(withName: "htGNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNUDew(on root: SCNNode) {
        if root.childNode(withName: "htGNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNUStone(on root: SCNNode) {
        if root.childNode(withName: "htGNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNUBase(on root: SCNNode) {
        if root.childNode(withName: "htGNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
