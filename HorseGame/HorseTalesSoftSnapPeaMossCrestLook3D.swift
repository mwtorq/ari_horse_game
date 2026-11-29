import SceneKit
import UIKit

/// Soft HT SoftSnapPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnapPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABUBlooms(on: root)
        addABUStems(on: root)
        addABULeaves(on: root)
        addABUBees(on: root)
        addABUDew(on: root)
        addABUGrass(on: root)
        addABUButterfly(on: root)
        addABUStone(on: root)
        addABUSoil(on: root)
        addABUCloth(on: root)
        addABUBase(on: root)
        addABUShadow(on: root)
        polishSoftSnapPeaMossCrestMaterials(on: root)
    }

    private static func addABUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnapPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABUStems(on root: SCNNode) {
        if root.childNode(withName: "htABUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnapPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABULeaves(on root: SCNNode) {
        if root.childNode(withName: "htABULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnapPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABUBees(on root: SCNNode) {
        if root.childNode(withName: "htABUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnapPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABUDew(on root: SCNNode) {
        if root.childNode(withName: "htABUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnapPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABUGrass(on root: SCNNode) {
        if root.childNode(withName: "htABUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnapPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnapPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABUStone(on root: SCNNode) {
        if root.childNode(withName: "htABUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnapPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABUSoil(on root: SCNNode) {
        if root.childNode(withName: "htABUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABUCloth(on root: SCNNode) {
        if root.childNode(withName: "htABUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABUBase(on root: SCNNode) {
        if root.childNode(withName: "htABUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABUShadow(on root: SCNNode) {
        if root.childNode(withName: "htABUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnapPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
