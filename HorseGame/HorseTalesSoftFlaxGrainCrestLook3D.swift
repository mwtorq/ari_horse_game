import SceneKit
import UIKit

/// Soft HT SoftFlaxGrainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxGrainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRhhBlooms(on: root)
        addRhhStems(on: root)
        addRhhLeaves(on: root)
        addRhhBees(on: root)
        addRhhDew(on: root)
        addRhhGrass(on: root)
        addRhhButterfly(on: root)
        addRhhStone(on: root)
        addRhhSoil(on: root)
        addRhhCloth(on: root)
        addRhhBase(on: root)
        addRhhShadow(on: root)
        polishSoftFlaxGrainCrestMaterials(on: root)
    }

    private static func addRhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxGrainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhhStems(on root: SCNNode) {
        if root.childNode(withName: "htRhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxGrainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxGrainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRhhBees(on root: SCNNode) {
        if root.childNode(withName: "htRhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxGrainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhhDew(on root: SCNNode) {
        if root.childNode(withName: "htRhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxGrainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htRhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxGrainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxGrainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhhStone(on root: SCNNode) {
        if root.childNode(withName: "htRhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxGrainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htRhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaxGrainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htRhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaxGrainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhhBase(on root: SCNNode) {
        if root.childNode(withName: "htRhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaxGrainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htRhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhhShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaxGrainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxGrainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
