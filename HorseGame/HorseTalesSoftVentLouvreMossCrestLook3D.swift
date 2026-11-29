import SceneKit
import UIKit

/// Soft HT SoftVentLouvreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVentLouvreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAURBlooms(on: root)
        addAURStems(on: root)
        addAURLeaves(on: root)
        addAURBees(on: root)
        addAURDew(on: root)
        addAURGrass(on: root)
        addAURButterfly(on: root)
        addAURStone(on: root)
        addAURSoil(on: root)
        addAURCloth(on: root)
        addAURBase(on: root)
        addAURShadow(on: root)
        polishSoftVentLouvreMossCrestMaterials(on: root)
    }

    private static func addAURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softVentLouvreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAURStems(on root: SCNNode) {
        if root.childNode(withName: "htAURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softVentLouvreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softVentLouvreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAURBees(on root: SCNNode) {
        if root.childNode(withName: "htAURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softVentLouvreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAURDew(on root: SCNNode) {
        if root.childNode(withName: "htAURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softVentLouvreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAURGrass(on root: SCNNode) {
        if root.childNode(withName: "htAURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softVentLouvreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softVentLouvreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAURStone(on root: SCNNode) {
        if root.childNode(withName: "htAURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softVentLouvreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAURSoil(on root: SCNNode) {
        if root.childNode(withName: "htAURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVentLouvreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAURCloth(on root: SCNNode) {
        if root.childNode(withName: "htAURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVentLouvreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAURBase(on root: SCNNode) {
        if root.childNode(withName: "htAURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVentLouvreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAURShadow(on root: SCNNode) {
        if root.childNode(withName: "htAURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAURShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVentLouvreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVentLouvreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
