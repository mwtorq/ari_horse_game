import SceneKit
import UIKit

/// Soft HT SoftStableExitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableExitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRYBlooms(on: root)
        addGRYStems(on: root)
        addGRYLeaves(on: root)
        addGRYBees(on: root)
        addGRYDew(on: root)
        addGRYGrass(on: root)
        addGRYButterfly(on: root)
        addGRYStone(on: root)
        addGRYSoil(on: root)
        addGRYCloth(on: root)
        addGRYBase(on: root)
        addGRYShadow(on: root)
        polishSoftStableExitMossCrestMaterials(on: root)
    }

    private static func addGRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableExitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRYStems(on root: SCNNode) {
        if root.childNode(withName: "htGRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableExitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableExitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRYBees(on root: SCNNode) {
        if root.childNode(withName: "htGRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableExitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRYDew(on root: SCNNode) {
        if root.childNode(withName: "htGRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableExitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableExitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableExitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRYStone(on root: SCNNode) {
        if root.childNode(withName: "htGRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableExitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableExitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableExitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRYBase(on root: SCNNode) {
        if root.childNode(withName: "htGRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableExitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableExitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableExitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
