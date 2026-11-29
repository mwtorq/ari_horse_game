import SceneKit
import UIKit

/// Soft HT SoftTreelessSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreelessSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXUBlooms(on: root)
        addAXUStems(on: root)
        addAXULeaves(on: root)
        addAXUBees(on: root)
        addAXUDew(on: root)
        addAXUGrass(on: root)
        addAXUButterfly(on: root)
        addAXUStone(on: root)
        addAXUSoil(on: root)
        addAXUCloth(on: root)
        addAXUBase(on: root)
        addAXUShadow(on: root)
        polishSoftTreelessSaddleMossCrestMaterials(on: root)
    }

    private static func addAXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreelessSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXUStems(on root: SCNNode) {
        if root.childNode(withName: "htAXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreelessSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreelessSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXUBees(on root: SCNNode) {
        if root.childNode(withName: "htAXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreelessSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXUDew(on root: SCNNode) {
        if root.childNode(withName: "htAXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreelessSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreelessSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreelessSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXUStone(on root: SCNNode) {
        if root.childNode(withName: "htAXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreelessSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreelessSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreelessSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXUBase(on root: SCNNode) {
        if root.childNode(withName: "htAXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreelessSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreelessSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreelessSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
