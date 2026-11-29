import SceneKit
import UIKit

/// Soft HT SoftEyeRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEUBlooms(on: root)
        addKEUStems(on: root)
        addKEULeaves(on: root)
        addKEUBees(on: root)
        addKEUDew(on: root)
        addKEUGrass(on: root)
        addKEUButterfly(on: root)
        addKEUStone(on: root)
        addKEUSoil(on: root)
        addKEUCloth(on: root)
        addKEUBase(on: root)
        addKEUShadow(on: root)
        polishSoftEyeRedBarnMossCrestMaterials(on: root)
    }

    private static func addKEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEUStems(on root: SCNNode) {
        if root.childNode(withName: "htKEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEUBees(on root: SCNNode) {
        if root.childNode(withName: "htKEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEUDew(on root: SCNNode) {
        if root.childNode(withName: "htKEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEUStone(on root: SCNNode) {
        if root.childNode(withName: "htKEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEUBase(on root: SCNNode) {
        if root.childNode(withName: "htKEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
