import SceneKit
import UIKit

/// Soft HT SoftAreteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAreteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZkwBlooms(on: root)
        addZkwStems(on: root)
        addZkwLeaves(on: root)
        addZkwBees(on: root)
        addZkwDew(on: root)
        addZkwGrass(on: root)
        addZkwButterfly(on: root)
        addZkwStone(on: root)
        addZkwSoil(on: root)
        addZkwCloth(on: root)
        addZkwBase(on: root)
        addZkwShadow(on: root)
        polishSoftAreteMossCrestMaterials(on: root)
    }

    private static func addZkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAreteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkwStems(on root: SCNNode) {
        if root.childNode(withName: "htZkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAreteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAreteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZkwBees(on root: SCNNode) {
        if root.childNode(withName: "htZkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAreteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkwDew(on root: SCNNode) {
        if root.childNode(withName: "htZkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAreteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAreteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAreteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkwStone(on root: SCNNode) {
        if root.childNode(withName: "htZkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAreteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkwBase(on root: SCNNode) {
        if root.childNode(withName: "htZkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAreteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
