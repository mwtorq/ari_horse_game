import SceneKit
import UIKit

/// Soft HT SoftCableClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAUBlooms(on: root)
        addEAUStems(on: root)
        addEAULeaves(on: root)
        addEAUBees(on: root)
        addEAUDew(on: root)
        addEAUGrass(on: root)
        addEAUButterfly(on: root)
        addEAUStone(on: root)
        addEAUSoil(on: root)
        addEAUCloth(on: root)
        addEAUBase(on: root)
        addEAUShadow(on: root)
        polishSoftCableClipMossCrestMaterials(on: root)
    }

    private static func addEAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAUStems(on root: SCNNode) {
        if root.childNode(withName: "htEAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAUBees(on root: SCNNode) {
        if root.childNode(withName: "htEAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAUDew(on root: SCNNode) {
        if root.childNode(withName: "htEAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAUStone(on root: SCNNode) {
        if root.childNode(withName: "htEAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCableClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCableClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAUBase(on root: SCNNode) {
        if root.childNode(withName: "htEAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCableClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCableClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
