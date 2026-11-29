import SceneKit
import UIKit

/// Soft HT SoftHayloftFloorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftFloorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSUBlooms(on: root)
        addGSUStems(on: root)
        addGSULeaves(on: root)
        addGSUBees(on: root)
        addGSUDew(on: root)
        addGSUGrass(on: root)
        addGSUButterfly(on: root)
        addGSUStone(on: root)
        addGSUSoil(on: root)
        addGSUCloth(on: root)
        addGSUBase(on: root)
        addGSUShadow(on: root)
        polishSoftHayloftFloorMossCrestMaterials(on: root)
    }

    private static func addGSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftFloorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSUStems(on root: SCNNode) {
        if root.childNode(withName: "htGSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftFloorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftFloorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSUBees(on root: SCNNode) {
        if root.childNode(withName: "htGSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftFloorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSUDew(on root: SCNNode) {
        if root.childNode(withName: "htGSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftFloorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftFloorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftFloorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSUStone(on root: SCNNode) {
        if root.childNode(withName: "htGSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftFloorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftFloorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftFloorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSUBase(on root: SCNNode) {
        if root.childNode(withName: "htGSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftFloorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftFloorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftFloorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
