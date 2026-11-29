import SceneKit
import UIKit

/// Soft HT SoftMillet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilletLook3D {

    static func applyAll(on root: SCNNode) {
        addSmlBlooms(on: root)
        addSmlStems(on: root)
        addSmlLeaves(on: root)
        addSmlBees(on: root)
        addSmlDew(on: root)
        addSmlGrass(on: root)
        addSmlButterfly(on: root)
        addSmlStone(on: root)
        addSmlSoil(on: root)
        addSmlCloth(on: root)
        addSmlBase(on: root)
        addSmlShadow(on: root)
        polishSoftMilletMaterials(on: root)
    }

    private static func addSmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilletBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmlStems(on root: SCNNode) {
        if root.childNode(withName: "htSmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilletStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilletLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmlBees(on root: SCNNode) {
        if root.childNode(withName: "htSmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilletBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmlDew(on root: SCNNode) {
        if root.childNode(withName: "htSmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilletDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilletGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilletButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmlStone(on root: SCNNode) {
        if root.childNode(withName: "htSmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilletStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilletSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilletCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmlBase(on root: SCNNode) {
        if root.childNode(withName: "htSmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilletBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilletShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilletMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
