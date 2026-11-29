import SceneKit
import UIKit

/// Soft HT SoftDillRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFYBlooms(on: root)
        addAFYStems(on: root)
        addAFYLeaves(on: root)
        addAFYBees(on: root)
        addAFYDew(on: root)
        addAFYGrass(on: root)
        addAFYButterfly(on: root)
        addAFYStone(on: root)
        addAFYSoil(on: root)
        addAFYCloth(on: root)
        addAFYBase(on: root)
        addAFYShadow(on: root)
        polishSoftDillRowMossCrestMaterials(on: root)
    }

    private static func addAFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFYStems(on root: SCNNode) {
        if root.childNode(withName: "htAFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFYBees(on root: SCNNode) {
        if root.childNode(withName: "htAFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFYDew(on root: SCNNode) {
        if root.childNode(withName: "htAFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFYStone(on root: SCNNode) {
        if root.childNode(withName: "htAFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFYBase(on root: SCNNode) {
        if root.childNode(withName: "htAFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
