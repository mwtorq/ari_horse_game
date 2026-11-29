import SceneKit
import UIKit

/// Soft HT SoftMandarinRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMandarinRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALYBlooms(on: root)
        addALYStems(on: root)
        addALYLeaves(on: root)
        addALYBees(on: root)
        addALYDew(on: root)
        addALYGrass(on: root)
        addALYButterfly(on: root)
        addALYStone(on: root)
        addALYSoil(on: root)
        addALYCloth(on: root)
        addALYBase(on: root)
        addALYShadow(on: root)
        polishSoftMandarinRowMossCrestMaterials(on: root)
    }

    private static func addALYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMandarinRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALYStems(on root: SCNNode) {
        if root.childNode(withName: "htALYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMandarinRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMandarinRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALYBees(on root: SCNNode) {
        if root.childNode(withName: "htALYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMandarinRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALYDew(on root: SCNNode) {
        if root.childNode(withName: "htALYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMandarinRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALYGrass(on root: SCNNode) {
        if root.childNode(withName: "htALYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMandarinRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMandarinRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALYStone(on root: SCNNode) {
        if root.childNode(withName: "htALYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMandarinRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALYSoil(on root: SCNNode) {
        if root.childNode(withName: "htALYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMandarinRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALYCloth(on root: SCNNode) {
        if root.childNode(withName: "htALYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMandarinRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALYBase(on root: SCNNode) {
        if root.childNode(withName: "htALYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMandarinRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALYShadow(on root: SCNNode) {
        if root.childNode(withName: "htALYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMandarinRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMandarinRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
