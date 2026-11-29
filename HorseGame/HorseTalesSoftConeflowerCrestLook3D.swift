import SceneKit
import UIKit

/// Soft HT SoftConeflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCfcBlooms(on: root)
        addCfcStems(on: root)
        addCfcLeaves(on: root)
        addCfcBees(on: root)
        addCfcDew(on: root)
        addCfcGrass(on: root)
        addCfcButterfly(on: root)
        addCfcStone(on: root)
        addCfcSoil(on: root)
        addCfcCloth(on: root)
        addCfcBase(on: root)
        addCfcShadow(on: root)
        polishSoftConeflowerCrestMaterials(on: root)
    }

    private static func addCfcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfcStems(on root: SCNNode) {
        if root.childNode(withName: "htCfcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfcBees(on root: SCNNode) {
        if root.childNode(withName: "htCfcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfcDew(on root: SCNNode) {
        if root.childNode(withName: "htCfcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfcStone(on root: SCNNode) {
        if root.childNode(withName: "htCfcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfcBase(on root: SCNNode) {
        if root.childNode(withName: "htCfcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
