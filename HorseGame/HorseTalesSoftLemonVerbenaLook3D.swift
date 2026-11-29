import SceneKit
import UIKit

/// Soft HT SoftLemonVerbena accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonVerbenaLook3D {

    static func applyAll(on root: SCNNode) {
        addLvbBlooms(on: root)
        addLvbStems(on: root)
        addLvbLeaves(on: root)
        addLvbBees(on: root)
        addLvbDew(on: root)
        addLvbGrass(on: root)
        addLvbButterfly(on: root)
        addLvbStone(on: root)
        addLvbSoil(on: root)
        addLvbCloth(on: root)
        addLvbBase(on: root)
        addLvbShadow(on: root)
        polishSoftLemonVerbenaMaterials(on: root)
    }

    private static func addLvbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLvbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonVerbenaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvbStems(on root: SCNNode) {
        if root.childNode(withName: "htLvbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonVerbenaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLvbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonVerbenaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLvbBees(on root: SCNNode) {
        if root.childNode(withName: "htLvbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonVerbenaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvbDew(on root: SCNNode) {
        if root.childNode(withName: "htLvbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonVerbenaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLvbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLvbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonVerbenaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLvbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLvbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonVerbenaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvbStone(on root: SCNNode) {
        if root.childNode(withName: "htLvbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonVerbenaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLvbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLvbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvbBase(on root: SCNNode) {
        if root.childNode(withName: "htLvbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLvbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonVerbenaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
