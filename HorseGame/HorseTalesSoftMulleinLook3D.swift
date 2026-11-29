import SceneKit
import UIKit

/// Soft HT SoftMullein accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulleinLook3D {

    static func applyAll(on root: SCNNode) {
        addMllBlooms(on: root)
        addMllStems(on: root)
        addMllLeaves(on: root)
        addMllBees(on: root)
        addMllDew(on: root)
        addMllGrass(on: root)
        addMllButterfly(on: root)
        addMllStone(on: root)
        addMllSoil(on: root)
        addMllCloth(on: root)
        addMllBase(on: root)
        addMllShadow(on: root)
        polishSoftMulleinMaterials(on: root)
    }

    private static func addMllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulleinBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMllStems(on root: SCNNode) {
        if root.childNode(withName: "htMllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulleinStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulleinLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMllBees(on root: SCNNode) {
        if root.childNode(withName: "htMllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulleinBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMllDew(on root: SCNNode) {
        if root.childNode(withName: "htMllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulleinDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMllGrass(on root: SCNNode) {
        if root.childNode(withName: "htMllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulleinGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulleinButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMllStone(on root: SCNNode) {
        if root.childNode(withName: "htMllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulleinStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMllSoil(on root: SCNNode) {
        if root.childNode(withName: "htMllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulleinSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMllCloth(on root: SCNNode) {
        if root.childNode(withName: "htMllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulleinCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMllBase(on root: SCNNode) {
        if root.childNode(withName: "htMllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulleinBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMllShadow(on root: SCNNode) {
        if root.childNode(withName: "htMllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMllShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulleinShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulleinMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
