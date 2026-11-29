import SceneKit
import UIKit

/// Soft HT SoftLilac accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLilacLook3D {

    static func applyAll(on root: SCNNode) {
        addSlkBlooms(on: root)
        addSlkStems(on: root)
        addSlkLeaves(on: root)
        addSlkBees(on: root)
        addSlkDew(on: root)
        addSlkGrass(on: root)
        addSlkButterfly(on: root)
        addSlkStone(on: root)
        addSlkSoil(on: root)
        addSlkCloth(on: root)
        addSlkBase(on: root)
        addSlkShadow(on: root)
        polishSoftLilacMaterials(on: root)
    }

    private static func addSlkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLilacBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlkStems(on root: SCNNode) {
        if root.childNode(withName: "htSlkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLilacStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLilacLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlkBees(on root: SCNNode) {
        if root.childNode(withName: "htSlkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLilacBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlkDew(on root: SCNNode) {
        if root.childNode(withName: "htSlkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLilacDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLilacGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLilacButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlkStone(on root: SCNNode) {
        if root.childNode(withName: "htSlkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLilacStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLilacSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLilacCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlkBase(on root: SCNNode) {
        if root.childNode(withName: "htSlkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLilacBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLilacShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLilacMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
