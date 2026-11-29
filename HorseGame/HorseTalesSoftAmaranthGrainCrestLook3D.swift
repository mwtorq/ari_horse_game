import SceneKit
import UIKit

/// Soft HT SoftAmaranthGrainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmaranthGrainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNhhBlooms(on: root)
        addNhhStems(on: root)
        addNhhLeaves(on: root)
        addNhhBees(on: root)
        addNhhDew(on: root)
        addNhhGrass(on: root)
        addNhhButterfly(on: root)
        addNhhStone(on: root)
        addNhhSoil(on: root)
        addNhhCloth(on: root)
        addNhhBase(on: root)
        addNhhShadow(on: root)
        polishSoftAmaranthGrainCrestMaterials(on: root)
    }

    private static func addNhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmaranthGrainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhhStems(on root: SCNNode) {
        if root.childNode(withName: "htNhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmaranthGrainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmaranthGrainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNhhBees(on root: SCNNode) {
        if root.childNode(withName: "htNhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmaranthGrainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhhDew(on root: SCNNode) {
        if root.childNode(withName: "htNhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmaranthGrainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htNhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmaranthGrainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmaranthGrainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhhStone(on root: SCNNode) {
        if root.childNode(withName: "htNhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmaranthGrainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htNhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthGrainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htNhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthGrainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhhBase(on root: SCNNode) {
        if root.childNode(withName: "htNhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthGrainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htNhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthGrainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmaranthGrainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
