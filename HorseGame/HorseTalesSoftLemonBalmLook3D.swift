import SceneKit
import UIKit

/// Soft HT SoftLemonBalm accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonBalmLook3D {

    static func applyAll(on root: SCNNode) {
        addLbmBlooms(on: root)
        addLbmStems(on: root)
        addLbmLeaves(on: root)
        addLbmBees(on: root)
        addLbmDew(on: root)
        addLbmGrass(on: root)
        addLbmButterfly(on: root)
        addLbmStone(on: root)
        addLbmSoil(on: root)
        addLbmCloth(on: root)
        addLbmBase(on: root)
        addLbmShadow(on: root)
        polishSoftLemonBalmMaterials(on: root)
    }

    private static func addLbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonBalmBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbmStems(on root: SCNNode) {
        if root.childNode(withName: "htLbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonBalmStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonBalmLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbmBees(on root: SCNNode) {
        if root.childNode(withName: "htLbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonBalmBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbmDew(on root: SCNNode) {
        if root.childNode(withName: "htLbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonBalmDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonBalmGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonBalmButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbmStone(on root: SCNNode) {
        if root.childNode(withName: "htLbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonBalmStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonBalmSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonBalmCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbmBase(on root: SCNNode) {
        if root.childNode(withName: "htLbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonBalmBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonBalmShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonBalmMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
