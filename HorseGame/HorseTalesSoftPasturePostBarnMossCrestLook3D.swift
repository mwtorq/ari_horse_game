import SceneKit
import UIKit

/// Soft HT SoftPasturePostBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasturePostBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYYBlooms(on: root)
        addGYYStems(on: root)
        addGYYLeaves(on: root)
        addGYYBees(on: root)
        addGYYDew(on: root)
        addGYYGrass(on: root)
        addGYYButterfly(on: root)
        addGYYStone(on: root)
        addGYYSoil(on: root)
        addGYYCloth(on: root)
        addGYYBase(on: root)
        addGYYShadow(on: root)
        polishSoftPasturePostBarnMossCrestMaterials(on: root)
    }

    private static func addGYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasturePostBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYYStems(on root: SCNNode) {
        if root.childNode(withName: "htGYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasturePostBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasturePostBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYYBees(on root: SCNNode) {
        if root.childNode(withName: "htGYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasturePostBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYYDew(on root: SCNNode) {
        if root.childNode(withName: "htGYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasturePostBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasturePostBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasturePostBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYYStone(on root: SCNNode) {
        if root.childNode(withName: "htGYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasturePostBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasturePostBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasturePostBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYYBase(on root: SCNNode) {
        if root.childNode(withName: "htGYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasturePostBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasturePostBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasturePostBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
