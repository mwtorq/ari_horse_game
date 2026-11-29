import SceneKit
import UIKit

/// Soft HT SoftStocksPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStocksPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEUBlooms(on: root)
        addGEUStems(on: root)
        addGEULeaves(on: root)
        addGEUBees(on: root)
        addGEUDew(on: root)
        addGEUGrass(on: root)
        addGEUButterfly(on: root)
        addGEUStone(on: root)
        addGEUSoil(on: root)
        addGEUCloth(on: root)
        addGEUBase(on: root)
        addGEUShadow(on: root)
        polishSoftStocksPadBarnMossCrestMaterials(on: root)
    }

    private static func addGEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStocksPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEUStems(on root: SCNNode) {
        if root.childNode(withName: "htGEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStocksPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStocksPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEUBees(on root: SCNNode) {
        if root.childNode(withName: "htGEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStocksPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEUDew(on root: SCNNode) {
        if root.childNode(withName: "htGEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStocksPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStocksPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStocksPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEUStone(on root: SCNNode) {
        if root.childNode(withName: "htGEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStocksPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStocksPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStocksPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEUBase(on root: SCNNode) {
        if root.childNode(withName: "htGEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStocksPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStocksPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStocksPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
