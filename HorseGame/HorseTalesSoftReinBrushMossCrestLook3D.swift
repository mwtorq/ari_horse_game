import SceneKit
import UIKit

/// Soft HT SoftReinBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHURBlooms(on: root)
        addHURStems(on: root)
        addHURLeaves(on: root)
        addHURBees(on: root)
        addHURDew(on: root)
        addHURGrass(on: root)
        addHURButterfly(on: root)
        addHURStone(on: root)
        addHURSoil(on: root)
        addHURCloth(on: root)
        addHURBase(on: root)
        addHURShadow(on: root)
        polishSoftReinBrushMossCrestMaterials(on: root)
    }

    private static func addHURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHURStems(on root: SCNNode) {
        if root.childNode(withName: "htHURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHURBees(on root: SCNNode) {
        if root.childNode(withName: "htHURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHURDew(on root: SCNNode) {
        if root.childNode(withName: "htHURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHURGrass(on root: SCNNode) {
        if root.childNode(withName: "htHURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHURStone(on root: SCNNode) {
        if root.childNode(withName: "htHURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHURSoil(on root: SCNNode) {
        if root.childNode(withName: "htHURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHURCloth(on root: SCNNode) {
        if root.childNode(withName: "htHURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHURBase(on root: SCNNode) {
        if root.childNode(withName: "htHURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHURShadow(on root: SCNNode) {
        if root.childNode(withName: "htHURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHURShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
