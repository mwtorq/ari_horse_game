import SceneKit
import UIKit

/// Soft HT SoftPurslane accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurslaneLook3D {

    static func applyAll(on root: SCNNode) {
        addPurBlooms(on: root)
        addPurStems(on: root)
        addPurLeaves(on: root)
        addPurBees(on: root)
        addPurDew(on: root)
        addPurGrass(on: root)
        addPurButterfly(on: root)
        addPurStone(on: root)
        addPurSoil(on: root)
        addPurCloth(on: root)
        addPurBase(on: root)
        addPurShadow(on: root)
        polishSoftPurslaneMaterials(on: root)
    }

    private static func addPurBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPurBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurslaneBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPurStems(on root: SCNNode) {
        if root.childNode(withName: "htPurStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurslaneStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPurLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPurLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurslaneLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPurBees(on root: SCNNode) {
        if root.childNode(withName: "htPurBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurslaneBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPurDew(on root: SCNNode) {
        if root.childNode(withName: "htPurDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurslaneDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPurGrass(on root: SCNNode) {
        if root.childNode(withName: "htPurGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurslaneGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPurButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPurButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurslaneButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPurStone(on root: SCNNode) {
        if root.childNode(withName: "htPurStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurslaneStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPurSoil(on root: SCNNode) {
        if root.childNode(withName: "htPurSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurslaneSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPurCloth(on root: SCNNode) {
        if root.childNode(withName: "htPurCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurslaneCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPurBase(on root: SCNNode) {
        if root.childNode(withName: "htPurBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurslaneBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPurShadow(on root: SCNNode) {
        if root.childNode(withName: "htPurShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPurShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurslaneShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurslaneMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
