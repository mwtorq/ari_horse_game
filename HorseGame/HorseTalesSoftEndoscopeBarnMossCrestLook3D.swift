import SceneKit
import UIKit

/// Soft HT SoftEndoscopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEndoscopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGYBlooms(on: root)
        addGGYStems(on: root)
        addGGYLeaves(on: root)
        addGGYBees(on: root)
        addGGYDew(on: root)
        addGGYGrass(on: root)
        addGGYButterfly(on: root)
        addGGYStone(on: root)
        addGGYSoil(on: root)
        addGGYCloth(on: root)
        addGGYBase(on: root)
        addGGYShadow(on: root)
        polishSoftEndoscopeBarnMossCrestMaterials(on: root)
    }

    private static func addGGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEndoscopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGYStems(on root: SCNNode) {
        if root.childNode(withName: "htGGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEndoscopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEndoscopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGYBees(on root: SCNNode) {
        if root.childNode(withName: "htGGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEndoscopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGYDew(on root: SCNNode) {
        if root.childNode(withName: "htGGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEndoscopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEndoscopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEndoscopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGYStone(on root: SCNNode) {
        if root.childNode(withName: "htGGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEndoscopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEndoscopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEndoscopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGYBase(on root: SCNNode) {
        if root.childNode(withName: "htGGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEndoscopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEndoscopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEndoscopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
