import SceneKit
import UIKit

/// Soft HT SoftTomatoCageRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTomatoCageRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJUBlooms(on: root)
        addAJUStems(on: root)
        addAJULeaves(on: root)
        addAJUBees(on: root)
        addAJUDew(on: root)
        addAJUGrass(on: root)
        addAJUButterfly(on: root)
        addAJUStone(on: root)
        addAJUSoil(on: root)
        addAJUCloth(on: root)
        addAJUBase(on: root)
        addAJUShadow(on: root)
        polishSoftTomatoCageRowMossCrestMaterials(on: root)
    }

    private static func addAJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTomatoCageRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJUStems(on root: SCNNode) {
        if root.childNode(withName: "htAJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTomatoCageRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTomatoCageRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJUBees(on root: SCNNode) {
        if root.childNode(withName: "htAJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTomatoCageRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJUDew(on root: SCNNode) {
        if root.childNode(withName: "htAJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTomatoCageRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTomatoCageRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTomatoCageRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJUStone(on root: SCNNode) {
        if root.childNode(withName: "htAJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTomatoCageRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTomatoCageRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTomatoCageRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJUBase(on root: SCNNode) {
        if root.childNode(withName: "htAJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTomatoCageRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTomatoCageRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTomatoCageRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
