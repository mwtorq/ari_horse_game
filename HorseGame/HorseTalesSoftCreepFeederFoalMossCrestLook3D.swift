import SceneKit
import UIKit

/// Soft HT SoftCreepFeederFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreepFeederFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCUBlooms(on: root)
        addGCUStems(on: root)
        addGCULeaves(on: root)
        addGCUBees(on: root)
        addGCUDew(on: root)
        addGCUGrass(on: root)
        addGCUButterfly(on: root)
        addGCUStone(on: root)
        addGCUSoil(on: root)
        addGCUCloth(on: root)
        addGCUBase(on: root)
        addGCUShadow(on: root)
        polishSoftCreepFeederFoalMossCrestMaterials(on: root)
    }

    private static func addGCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreepFeederFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCUStems(on root: SCNNode) {
        if root.childNode(withName: "htGCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreepFeederFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreepFeederFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCUBees(on root: SCNNode) {
        if root.childNode(withName: "htGCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreepFeederFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCUDew(on root: SCNNode) {
        if root.childNode(withName: "htGCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreepFeederFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreepFeederFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreepFeederFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCUStone(on root: SCNNode) {
        if root.childNode(withName: "htGCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreepFeederFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCreepFeederFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCreepFeederFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCUBase(on root: SCNNode) {
        if root.childNode(withName: "htGCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCreepFeederFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCreepFeederFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreepFeederFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
