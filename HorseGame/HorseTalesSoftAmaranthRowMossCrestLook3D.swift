import SceneKit
import UIKit

/// Soft HT SoftAmaranthRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmaranthRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEEBlooms(on: root)
        addAEEStems(on: root)
        addAEELeaves(on: root)
        addAEEBees(on: root)
        addAEEDew(on: root)
        addAEEGrass(on: root)
        addAEEButterfly(on: root)
        addAEEStone(on: root)
        addAEESoil(on: root)
        addAEECloth(on: root)
        addAEEBase(on: root)
        addAEEShadow(on: root)
        polishSoftAmaranthRowMossCrestMaterials(on: root)
    }

    private static func addAEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmaranthRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEEStems(on root: SCNNode) {
        if root.childNode(withName: "htAEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmaranthRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmaranthRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEEBees(on root: SCNNode) {
        if root.childNode(withName: "htAEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmaranthRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEEDew(on root: SCNNode) {
        if root.childNode(withName: "htAEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmaranthRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmaranthRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmaranthRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEEStone(on root: SCNNode) {
        if root.childNode(withName: "htAEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmaranthRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEESoil(on root: SCNNode) {
        if root.childNode(withName: "htAEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAmaranthRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEECloth(on root: SCNNode) {
        if root.childNode(withName: "htAEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAmaranthRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEEBase(on root: SCNNode) {
        if root.childNode(withName: "htAEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAmaranthRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAmaranthRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmaranthRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
