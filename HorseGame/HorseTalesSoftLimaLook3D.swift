import SceneKit
import UIKit

/// Soft HT SoftLima accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimaLook3D {

    static func applyAll(on root: SCNNode) {
        addLimBlooms(on: root)
        addLimStems(on: root)
        addLimLeaves(on: root)
        addLimBees(on: root)
        addLimDew(on: root)
        addLimGrass(on: root)
        addLimButterfly(on: root)
        addLimStone(on: root)
        addLimSoil(on: root)
        addLimCloth(on: root)
        addLimBase(on: root)
        addLimShadow(on: root)
        polishSoftLimaMaterials(on: root)
    }

    private static func addLimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLimStems(on root: SCNNode) {
        if root.childNode(withName: "htLimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLimBees(on root: SCNNode) {
        if root.childNode(withName: "htLimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLimDew(on root: SCNNode) {
        if root.childNode(withName: "htLimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLimGrass(on root: SCNNode) {
        if root.childNode(withName: "htLimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLimStone(on root: SCNNode) {
        if root.childNode(withName: "htLimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLimSoil(on root: SCNNode) {
        if root.childNode(withName: "htLimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLimCloth(on root: SCNNode) {
        if root.childNode(withName: "htLimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLimBase(on root: SCNNode) {
        if root.childNode(withName: "htLimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLimShadow(on root: SCNNode) {
        if root.childNode(withName: "htLimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLimShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
