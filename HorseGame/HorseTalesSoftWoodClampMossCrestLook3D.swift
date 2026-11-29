import SceneKit
import UIKit

/// Soft HT SoftWoodClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCURBlooms(on: root)
        addCURStems(on: root)
        addCURLeaves(on: root)
        addCURBees(on: root)
        addCURDew(on: root)
        addCURGrass(on: root)
        addCURButterfly(on: root)
        addCURStone(on: root)
        addCURSoil(on: root)
        addCURCloth(on: root)
        addCURBase(on: root)
        addCURShadow(on: root)
        polishSoftWoodClampMossCrestMaterials(on: root)
    }

    private static func addCURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCURStems(on root: SCNNode) {
        if root.childNode(withName: "htCURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCURBees(on root: SCNNode) {
        if root.childNode(withName: "htCURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCURDew(on root: SCNNode) {
        if root.childNode(withName: "htCURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCURGrass(on root: SCNNode) {
        if root.childNode(withName: "htCURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCURStone(on root: SCNNode) {
        if root.childNode(withName: "htCURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCURSoil(on root: SCNNode) {
        if root.childNode(withName: "htCURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCURCloth(on root: SCNNode) {
        if root.childNode(withName: "htCURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCURBase(on root: SCNNode) {
        if root.childNode(withName: "htCURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCURShadow(on root: SCNNode) {
        if root.childNode(withName: "htCURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCURShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoodClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
