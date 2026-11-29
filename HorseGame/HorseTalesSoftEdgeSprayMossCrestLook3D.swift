import SceneKit
import UIKit

/// Soft HT SoftEdgeSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJYBlooms(on: root)
        addKJYStems(on: root)
        addKJYLeaves(on: root)
        addKJYBees(on: root)
        addKJYDew(on: root)
        addKJYGrass(on: root)
        addKJYButterfly(on: root)
        addKJYStone(on: root)
        addKJYSoil(on: root)
        addKJYCloth(on: root)
        addKJYBase(on: root)
        addKJYShadow(on: root)
        polishSoftEdgeSprayMossCrestMaterials(on: root)
    }

    private static func addKJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJYStems(on root: SCNNode) {
        if root.childNode(withName: "htKJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJYBees(on root: SCNNode) {
        if root.childNode(withName: "htKJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJYDew(on root: SCNNode) {
        if root.childNode(withName: "htKJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJYStone(on root: SCNNode) {
        if root.childNode(withName: "htKJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJYBase(on root: SCNNode) {
        if root.childNode(withName: "htKJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
