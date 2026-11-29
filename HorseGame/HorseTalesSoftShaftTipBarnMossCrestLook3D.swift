import SceneKit
import UIKit

/// Soft HT SoftShaftTipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftTipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGUBlooms(on: root)
        addKGUStems(on: root)
        addKGULeaves(on: root)
        addKGUBees(on: root)
        addKGUDew(on: root)
        addKGUGrass(on: root)
        addKGUButterfly(on: root)
        addKGUStone(on: root)
        addKGUSoil(on: root)
        addKGUCloth(on: root)
        addKGUBase(on: root)
        addKGUShadow(on: root)
        polishSoftShaftTipBarnMossCrestMaterials(on: root)
    }

    private static func addKGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftTipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGUStems(on root: SCNNode) {
        if root.childNode(withName: "htKGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftTipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftTipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGUBees(on root: SCNNode) {
        if root.childNode(withName: "htKGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftTipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGUDew(on root: SCNNode) {
        if root.childNode(withName: "htKGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftTipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftTipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftTipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGUStone(on root: SCNNode) {
        if root.childNode(withName: "htKGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftTipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftTipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftTipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGUBase(on root: SCNNode) {
        if root.childNode(withName: "htKGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftTipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftTipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftTipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
