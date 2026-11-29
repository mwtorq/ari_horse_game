import SceneKit
import UIKit

/// Soft HT SoftRimClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHUBlooms(on: root)
        addKHUStems(on: root)
        addKHULeaves(on: root)
        addKHUBees(on: root)
        addKHUDew(on: root)
        addKHUGrass(on: root)
        addKHUButterfly(on: root)
        addKHUStone(on: root)
        addKHUSoil(on: root)
        addKHUCloth(on: root)
        addKHUBase(on: root)
        addKHUShadow(on: root)
        polishSoftRimClockBarnMossCrestMaterials(on: root)
    }

    private static func addKHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHUStems(on root: SCNNode) {
        if root.childNode(withName: "htKHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHUBees(on root: SCNNode) {
        if root.childNode(withName: "htKHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHUDew(on root: SCNNode) {
        if root.childNode(withName: "htKHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHUStone(on root: SCNNode) {
        if root.childNode(withName: "htKHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHUBase(on root: SCNNode) {
        if root.childNode(withName: "htKHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
