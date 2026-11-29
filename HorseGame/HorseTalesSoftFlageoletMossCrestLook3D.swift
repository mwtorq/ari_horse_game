import SceneKit
import UIKit

/// Soft HT SoftFlageoletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlageoletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABNBlooms(on: root)
        addABNStems(on: root)
        addABNLeaves(on: root)
        addABNBees(on: root)
        addABNDew(on: root)
        addABNGrass(on: root)
        addABNButterfly(on: root)
        addABNStone(on: root)
        addABNSoil(on: root)
        addABNCloth(on: root)
        addABNBase(on: root)
        addABNShadow(on: root)
        polishSoftFlageoletMossCrestMaterials(on: root)
    }

    private static func addABNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlageoletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABNStems(on root: SCNNode) {
        if root.childNode(withName: "htABNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlageoletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlageoletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABNBees(on root: SCNNode) {
        if root.childNode(withName: "htABNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlageoletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABNDew(on root: SCNNode) {
        if root.childNode(withName: "htABNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlageoletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABNGrass(on root: SCNNode) {
        if root.childNode(withName: "htABNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlageoletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlageoletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABNStone(on root: SCNNode) {
        if root.childNode(withName: "htABNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlageoletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABNSoil(on root: SCNNode) {
        if root.childNode(withName: "htABNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlageoletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABNCloth(on root: SCNNode) {
        if root.childNode(withName: "htABNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlageoletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABNBase(on root: SCNNode) {
        if root.childNode(withName: "htABNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlageoletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABNShadow(on root: SCNNode) {
        if root.childNode(withName: "htABNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlageoletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlageoletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
