import SceneKit
import UIKit

/// Soft HT SoftLavender accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLavenderLook3D {

    static func applyAll(on root: SCNNode) {
        addLvdBlooms(on: root)
        addLvdStems(on: root)
        addLvdLeaves(on: root)
        addLvdBees(on: root)
        addLvdDew(on: root)
        addLvdGrass(on: root)
        addLvdButterfly(on: root)
        addLvdStone(on: root)
        addLvdSoil(on: root)
        addLvdCloth(on: root)
        addLvdBase(on: root)
        addLvdShadow(on: root)
        polishSoftLavenderMaterials(on: root)
    }

    private static func addLvdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLvdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLavenderBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvdStems(on root: SCNNode) {
        if root.childNode(withName: "htLvdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLavenderStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLvdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLavenderLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLvdBees(on root: SCNNode) {
        if root.childNode(withName: "htLvdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLavenderBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvdDew(on root: SCNNode) {
        if root.childNode(withName: "htLvdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLavenderDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLvdGrass(on root: SCNNode) {
        if root.childNode(withName: "htLvdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLavenderGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLvdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLvdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLavenderButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvdStone(on root: SCNNode) {
        if root.childNode(withName: "htLvdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLavenderStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvdSoil(on root: SCNNode) {
        if root.childNode(withName: "htLvdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvdCloth(on root: SCNNode) {
        if root.childNode(withName: "htLvdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvdBase(on root: SCNNode) {
        if root.childNode(withName: "htLvdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvdShadow(on root: SCNNode) {
        if root.childNode(withName: "htLvdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLavenderMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
