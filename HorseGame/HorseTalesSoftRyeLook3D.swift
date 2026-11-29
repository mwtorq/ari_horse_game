import SceneKit
import UIKit

/// Soft HT SoftRye accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRyeLook3D {

    static func applyAll(on root: SCNNode) {
        addSryBlooms(on: root)
        addSryStems(on: root)
        addSryLeaves(on: root)
        addSryBees(on: root)
        addSryDew(on: root)
        addSryGrass(on: root)
        addSryButterfly(on: root)
        addSryStone(on: root)
        addSrySoil(on: root)
        addSryCloth(on: root)
        addSryBase(on: root)
        addSryShadow(on: root)
        polishSoftRyeMaterials(on: root)
    }

    private static func addSryBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSryBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRyeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSryStems(on root: SCNNode) {
        if root.childNode(withName: "htSryStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRyeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSryLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSryLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRyeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSryBees(on root: SCNNode) {
        if root.childNode(withName: "htSryBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRyeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSryDew(on root: SCNNode) {
        if root.childNode(withName: "htSryDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRyeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSryGrass(on root: SCNNode) {
        if root.childNode(withName: "htSryGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRyeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSryButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSryButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRyeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSryStone(on root: SCNNode) {
        if root.childNode(withName: "htSryStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRyeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrySoil(on root: SCNNode) {
        if root.childNode(withName: "htSrySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSryCloth(on root: SCNNode) {
        if root.childNode(withName: "htSryCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSryBase(on root: SCNNode) {
        if root.childNode(withName: "htSryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSryShadow(on root: SCNNode) {
        if root.childNode(withName: "htSryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSryShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRyeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
