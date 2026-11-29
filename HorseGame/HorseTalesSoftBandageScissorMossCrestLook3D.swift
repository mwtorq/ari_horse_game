import SceneKit
import UIKit

/// Soft HT SoftBandageScissorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandageScissorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDYBlooms(on: root)
        addGDYStems(on: root)
        addGDYLeaves(on: root)
        addGDYBees(on: root)
        addGDYDew(on: root)
        addGDYGrass(on: root)
        addGDYButterfly(on: root)
        addGDYStone(on: root)
        addGDYSoil(on: root)
        addGDYCloth(on: root)
        addGDYBase(on: root)
        addGDYShadow(on: root)
        polishSoftBandageScissorMossCrestMaterials(on: root)
    }

    private static func addGDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandageScissorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDYStems(on root: SCNNode) {
        if root.childNode(withName: "htGDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandageScissorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandageScissorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDYBees(on root: SCNNode) {
        if root.childNode(withName: "htGDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandageScissorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDYDew(on root: SCNNode) {
        if root.childNode(withName: "htGDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandageScissorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandageScissorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandageScissorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDYStone(on root: SCNNode) {
        if root.childNode(withName: "htGDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandageScissorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandageScissorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandageScissorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDYBase(on root: SCNNode) {
        if root.childNode(withName: "htGDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandageScissorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandageScissorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandageScissorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
