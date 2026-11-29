import SceneKit
import UIKit

/// Soft HT SoftSilesianPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilesianPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPUBlooms(on: root)
        addBPUStems(on: root)
        addBPULeaves(on: root)
        addBPUBees(on: root)
        addBPUDew(on: root)
        addBPUGrass(on: root)
        addBPUButterfly(on: root)
        addBPUStone(on: root)
        addBPUSoil(on: root)
        addBPUCloth(on: root)
        addBPUBase(on: root)
        addBPUShadow(on: root)
        polishSoftSilesianPigeonMossCrestMaterials(on: root)
    }

    private static func addBPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilesianPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPUStems(on root: SCNNode) {
        if root.childNode(withName: "htBPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilesianPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilesianPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPUBees(on root: SCNNode) {
        if root.childNode(withName: "htBPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilesianPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPUDew(on root: SCNNode) {
        if root.childNode(withName: "htBPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilesianPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilesianPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilesianPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPUStone(on root: SCNNode) {
        if root.childNode(withName: "htBPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilesianPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilesianPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilesianPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPUBase(on root: SCNNode) {
        if root.childNode(withName: "htBPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilesianPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilesianPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilesianPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
