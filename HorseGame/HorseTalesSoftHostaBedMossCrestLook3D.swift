import SceneKit
import UIKit

/// Soft HT SoftHostaBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHostaBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANUBlooms(on: root)
        addANUStems(on: root)
        addANULeaves(on: root)
        addANUBees(on: root)
        addANUDew(on: root)
        addANUGrass(on: root)
        addANUButterfly(on: root)
        addANUStone(on: root)
        addANUSoil(on: root)
        addANUCloth(on: root)
        addANUBase(on: root)
        addANUShadow(on: root)
        polishSoftHostaBedMossCrestMaterials(on: root)
    }

    private static func addANUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHostaBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANUStems(on root: SCNNode) {
        if root.childNode(withName: "htANUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHostaBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANULeaves(on root: SCNNode) {
        if root.childNode(withName: "htANULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHostaBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANUBees(on root: SCNNode) {
        if root.childNode(withName: "htANUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHostaBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANUDew(on root: SCNNode) {
        if root.childNode(withName: "htANUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHostaBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANUGrass(on root: SCNNode) {
        if root.childNode(withName: "htANUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHostaBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHostaBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANUStone(on root: SCNNode) {
        if root.childNode(withName: "htANUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHostaBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANUSoil(on root: SCNNode) {
        if root.childNode(withName: "htANUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHostaBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANUCloth(on root: SCNNode) {
        if root.childNode(withName: "htANUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHostaBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANUBase(on root: SCNNode) {
        if root.childNode(withName: "htANUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHostaBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANUShadow(on root: SCNNode) {
        if root.childNode(withName: "htANUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHostaBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHostaBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
