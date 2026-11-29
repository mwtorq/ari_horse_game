import SceneKit
import UIKit

/// Soft HT SoftSweatScraperBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatScraperBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFUBlooms(on: root)
        addFFUStems(on: root)
        addFFULeaves(on: root)
        addFFUBees(on: root)
        addFFUDew(on: root)
        addFFUGrass(on: root)
        addFFUButterfly(on: root)
        addFFUStone(on: root)
        addFFUSoil(on: root)
        addFFUCloth(on: root)
        addFFUBase(on: root)
        addFFUShadow(on: root)
        polishSoftSweatScraperBarnMossCrestMaterials(on: root)
    }

    private static func addFFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatScraperBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFUStems(on root: SCNNode) {
        if root.childNode(withName: "htFFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatScraperBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatScraperBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFUBees(on root: SCNNode) {
        if root.childNode(withName: "htFFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatScraperBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFUDew(on root: SCNNode) {
        if root.childNode(withName: "htFFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatScraperBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatScraperBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatScraperBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFUStone(on root: SCNNode) {
        if root.childNode(withName: "htFFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatScraperBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweatScraperBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweatScraperBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFUBase(on root: SCNNode) {
        if root.childNode(withName: "htFFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweatScraperBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweatScraperBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatScraperBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
