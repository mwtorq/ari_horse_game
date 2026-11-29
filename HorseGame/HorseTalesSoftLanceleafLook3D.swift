import SceneKit
import UIKit

/// Soft HT SoftLanceleaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanceleafLook3D {

    static func applyAll(on root: SCNNode) {
        addLncBlooms(on: root)
        addLncStems(on: root)
        addLncLeaves(on: root)
        addLncBees(on: root)
        addLncDew(on: root)
        addLncGrass(on: root)
        addLncButterfly(on: root)
        addLncStone(on: root)
        addLncSoil(on: root)
        addLncCloth(on: root)
        addLncBase(on: root)
        addLncShadow(on: root)
        polishSoftLanceleafMaterials(on: root)
    }

    private static func addLncBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLncBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanceleafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLncStems(on root: SCNNode) {
        if root.childNode(withName: "htLncStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanceleafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLncLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLncLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanceleafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLncBees(on root: SCNNode) {
        if root.childNode(withName: "htLncBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanceleafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLncDew(on root: SCNNode) {
        if root.childNode(withName: "htLncDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanceleafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLncGrass(on root: SCNNode) {
        if root.childNode(withName: "htLncGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanceleafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLncButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLncButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanceleafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLncStone(on root: SCNNode) {
        if root.childNode(withName: "htLncStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanceleafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLncSoil(on root: SCNNode) {
        if root.childNode(withName: "htLncSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanceleafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLncCloth(on root: SCNNode) {
        if root.childNode(withName: "htLncCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanceleafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLncBase(on root: SCNNode) {
        if root.childNode(withName: "htLncBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanceleafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLncShadow(on root: SCNNode) {
        if root.childNode(withName: "htLncShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLncShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanceleafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanceleafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
