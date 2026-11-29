import SceneKit
import UIKit

/// Soft HT SoftWildLettuce accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildLettuceLook3D {

    static func applyAll(on root: SCNNode) {
        addWltBlooms(on: root)
        addWltStems(on: root)
        addWltLeaves(on: root)
        addWltBees(on: root)
        addWltDew(on: root)
        addWltGrass(on: root)
        addWltButterfly(on: root)
        addWltStone(on: root)
        addWltSoil(on: root)
        addWltCloth(on: root)
        addWltBase(on: root)
        addWltShadow(on: root)
        polishSoftWildLettuceMaterials(on: root)
    }

    private static func addWltBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWltBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildLettuceBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWltStems(on root: SCNNode) {
        if root.childNode(withName: "htWltStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildLettuceStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWltLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWltLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildLettuceLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWltBees(on root: SCNNode) {
        if root.childNode(withName: "htWltBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildLettuceBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWltDew(on root: SCNNode) {
        if root.childNode(withName: "htWltDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildLettuceDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWltGrass(on root: SCNNode) {
        if root.childNode(withName: "htWltGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildLettuceGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWltButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWltButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildLettuceButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWltStone(on root: SCNNode) {
        if root.childNode(withName: "htWltStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildLettuceStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWltSoil(on root: SCNNode) {
        if root.childNode(withName: "htWltSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildLettuceSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWltCloth(on root: SCNNode) {
        if root.childNode(withName: "htWltCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildLettuceCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWltBase(on root: SCNNode) {
        if root.childNode(withName: "htWltBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildLettuceBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWltShadow(on root: SCNNode) {
        if root.childNode(withName: "htWltShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWltShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildLettuceShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildLettuceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
