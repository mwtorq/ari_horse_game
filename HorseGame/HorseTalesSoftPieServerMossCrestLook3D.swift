import SceneKit
import UIKit

/// Soft HT SoftPieServerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPieServerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWYBlooms(on: root)
        addDWYStems(on: root)
        addDWYLeaves(on: root)
        addDWYBees(on: root)
        addDWYDew(on: root)
        addDWYGrass(on: root)
        addDWYButterfly(on: root)
        addDWYStone(on: root)
        addDWYSoil(on: root)
        addDWYCloth(on: root)
        addDWYBase(on: root)
        addDWYShadow(on: root)
        polishSoftPieServerMossCrestMaterials(on: root)
    }

    private static func addDWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPieServerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWYStems(on root: SCNNode) {
        if root.childNode(withName: "htDWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPieServerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPieServerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWYBees(on root: SCNNode) {
        if root.childNode(withName: "htDWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPieServerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWYDew(on root: SCNNode) {
        if root.childNode(withName: "htDWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPieServerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPieServerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPieServerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWYStone(on root: SCNNode) {
        if root.childNode(withName: "htDWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPieServerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPieServerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPieServerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWYBase(on root: SCNNode) {
        if root.childNode(withName: "htDWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPieServerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPieServerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPieServerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
