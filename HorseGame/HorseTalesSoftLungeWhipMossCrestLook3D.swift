import SceneKit
import UIKit

/// Soft HT SoftLungeWhipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeWhipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVUBlooms(on: root)
        addAVUStems(on: root)
        addAVULeaves(on: root)
        addAVUBees(on: root)
        addAVUDew(on: root)
        addAVUGrass(on: root)
        addAVUButterfly(on: root)
        addAVUStone(on: root)
        addAVUSoil(on: root)
        addAVUCloth(on: root)
        addAVUBase(on: root)
        addAVUShadow(on: root)
        polishSoftLungeWhipMossCrestMaterials(on: root)
    }

    private static func addAVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeWhipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVUStems(on root: SCNNode) {
        if root.childNode(withName: "htAVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeWhipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeWhipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVUBees(on root: SCNNode) {
        if root.childNode(withName: "htAVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeWhipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVUDew(on root: SCNNode) {
        if root.childNode(withName: "htAVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeWhipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeWhipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeWhipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVUStone(on root: SCNNode) {
        if root.childNode(withName: "htAVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeWhipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeWhipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeWhipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVUBase(on root: SCNNode) {
        if root.childNode(withName: "htAVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeWhipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeWhipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeWhipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
