import SceneKit
import UIKit

/// Soft HT SoftPeachRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeachRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJYBlooms(on: root)
        addAJYStems(on: root)
        addAJYLeaves(on: root)
        addAJYBees(on: root)
        addAJYDew(on: root)
        addAJYGrass(on: root)
        addAJYButterfly(on: root)
        addAJYStone(on: root)
        addAJYSoil(on: root)
        addAJYCloth(on: root)
        addAJYBase(on: root)
        addAJYShadow(on: root)
        polishSoftPeachRowMossCrestMaterials(on: root)
    }

    private static func addAJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeachRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJYStems(on root: SCNNode) {
        if root.childNode(withName: "htAJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeachRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeachRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJYBees(on root: SCNNode) {
        if root.childNode(withName: "htAJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeachRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJYDew(on root: SCNNode) {
        if root.childNode(withName: "htAJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeachRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeachRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeachRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJYStone(on root: SCNNode) {
        if root.childNode(withName: "htAJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeachRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJYBase(on root: SCNNode) {
        if root.childNode(withName: "htAJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeachRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeachRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
