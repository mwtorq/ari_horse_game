import SceneKit
import UIKit

/// Soft HT SoftEyeBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEYBlooms(on: root)
        addKEYStems(on: root)
        addKEYLeaves(on: root)
        addKEYBees(on: root)
        addKEYDew(on: root)
        addKEYGrass(on: root)
        addKEYButterfly(on: root)
        addKEYStone(on: root)
        addKEYSoil(on: root)
        addKEYCloth(on: root)
        addKEYBase(on: root)
        addKEYShadow(on: root)
        polishSoftEyeBrushMossCrestMaterials(on: root)
    }

    private static func addKEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEYStems(on root: SCNNode) {
        if root.childNode(withName: "htKEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEYBees(on root: SCNNode) {
        if root.childNode(withName: "htKEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEYDew(on root: SCNNode) {
        if root.childNode(withName: "htKEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEYStone(on root: SCNNode) {
        if root.childNode(withName: "htKEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEYBase(on root: SCNNode) {
        if root.childNode(withName: "htKEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
