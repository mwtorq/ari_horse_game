import SceneKit
import UIKit

/// Soft HT SoftFlowerBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowerBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYYBlooms(on: root)
        addAYYStems(on: root)
        addAYYLeaves(on: root)
        addAYYBees(on: root)
        addAYYDew(on: root)
        addAYYGrass(on: root)
        addAYYButterfly(on: root)
        addAYYStone(on: root)
        addAYYSoil(on: root)
        addAYYCloth(on: root)
        addAYYBase(on: root)
        addAYYShadow(on: root)
        polishSoftFlowerBoxMossCrestMaterials(on: root)
    }

    private static func addAYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowerBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYYStems(on root: SCNNode) {
        if root.childNode(withName: "htAYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowerBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowerBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYYBees(on root: SCNNode) {
        if root.childNode(withName: "htAYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowerBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYYDew(on root: SCNNode) {
        if root.childNode(withName: "htAYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowerBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowerBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowerBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYYStone(on root: SCNNode) {
        if root.childNode(withName: "htAYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowerBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlowerBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlowerBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYYBase(on root: SCNNode) {
        if root.childNode(withName: "htAYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlowerBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlowerBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowerBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
