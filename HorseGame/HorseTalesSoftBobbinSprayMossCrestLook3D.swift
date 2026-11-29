import SceneKit
import UIKit

/// Soft HT SoftBobbinSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDUBlooms(on: root)
        addKDUStems(on: root)
        addKDULeaves(on: root)
        addKDUBees(on: root)
        addKDUDew(on: root)
        addKDUGrass(on: root)
        addKDUButterfly(on: root)
        addKDUStone(on: root)
        addKDUSoil(on: root)
        addKDUCloth(on: root)
        addKDUBase(on: root)
        addKDUShadow(on: root)
        polishSoftBobbinSprayMossCrestMaterials(on: root)
    }

    private static func addKDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDUStems(on root: SCNNode) {
        if root.childNode(withName: "htKDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDUBees(on root: SCNNode) {
        if root.childNode(withName: "htKDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDUDew(on root: SCNNode) {
        if root.childNode(withName: "htKDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDUStone(on root: SCNNode) {
        if root.childNode(withName: "htKDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDUBase(on root: SCNNode) {
        if root.childNode(withName: "htKDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
