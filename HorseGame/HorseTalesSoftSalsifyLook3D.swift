import SceneKit
import UIKit

/// Soft HT SoftSalsify accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalsifyLook3D {

    static func applyAll(on root: SCNNode) {
        addSlfBlooms(on: root)
        addSlfStems(on: root)
        addSlfLeaves(on: root)
        addSlfBees(on: root)
        addSlfDew(on: root)
        addSlfGrass(on: root)
        addSlfButterfly(on: root)
        addSlfStone(on: root)
        addSlfSoil(on: root)
        addSlfCloth(on: root)
        addSlfBase(on: root)
        addSlfShadow(on: root)
        polishSoftSalsifyMaterials(on: root)
    }

    private static func addSlfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalsifyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlfStems(on root: SCNNode) {
        if root.childNode(withName: "htSlfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalsifyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalsifyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlfBees(on root: SCNNode) {
        if root.childNode(withName: "htSlfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalsifyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlfDew(on root: SCNNode) {
        if root.childNode(withName: "htSlfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalsifyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalsifyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalsifyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlfStone(on root: SCNNode) {
        if root.childNode(withName: "htSlfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalsifyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalsifySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalsifyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlfBase(on root: SCNNode) {
        if root.childNode(withName: "htSlfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalsifyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalsifyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalsifyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
