import SceneKit
import UIKit

/// Soft HT SoftSocketRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSocketRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECUBlooms(on: root)
        addECUStems(on: root)
        addECULeaves(on: root)
        addECUBees(on: root)
        addECUDew(on: root)
        addECUGrass(on: root)
        addECUButterfly(on: root)
        addECUStone(on: root)
        addECUSoil(on: root)
        addECUCloth(on: root)
        addECUBase(on: root)
        addECUShadow(on: root)
        polishSoftSocketRailMossCrestMaterials(on: root)
    }

    private static func addECUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSocketRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECUStems(on root: SCNNode) {
        if root.childNode(withName: "htECUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSocketRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECULeaves(on root: SCNNode) {
        if root.childNode(withName: "htECULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSocketRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECUBees(on root: SCNNode) {
        if root.childNode(withName: "htECUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSocketRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECUDew(on root: SCNNode) {
        if root.childNode(withName: "htECUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSocketRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECUGrass(on root: SCNNode) {
        if root.childNode(withName: "htECUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSocketRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSocketRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECUStone(on root: SCNNode) {
        if root.childNode(withName: "htECUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSocketRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECUSoil(on root: SCNNode) {
        if root.childNode(withName: "htECUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSocketRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECUCloth(on root: SCNNode) {
        if root.childNode(withName: "htECUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSocketRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECUBase(on root: SCNNode) {
        if root.childNode(withName: "htECUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSocketRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECUShadow(on root: SCNNode) {
        if root.childNode(withName: "htECUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSocketRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSocketRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
