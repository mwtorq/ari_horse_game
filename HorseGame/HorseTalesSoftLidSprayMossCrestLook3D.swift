import SceneKit
import UIKit

/// Soft HT SoftLidSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKACBlooms(on: root)
        addKACStems(on: root)
        addKACLeaves(on: root)
        addKACBees(on: root)
        addKACDew(on: root)
        addKACGrass(on: root)
        addKACButterfly(on: root)
        addKACStone(on: root)
        addKACSoil(on: root)
        addKACCloth(on: root)
        addKACBase(on: root)
        addKACShadow(on: root)
        polishSoftLidSprayMossCrestMaterials(on: root)
    }

    private static func addKACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKACStems(on root: SCNNode) {
        if root.childNode(withName: "htKACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKACBees(on root: SCNNode) {
        if root.childNode(withName: "htKACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKACDew(on root: SCNNode) {
        if root.childNode(withName: "htKACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKACGrass(on root: SCNNode) {
        if root.childNode(withName: "htKACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKACStone(on root: SCNNode) {
        if root.childNode(withName: "htKACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKACSoil(on root: SCNNode) {
        if root.childNode(withName: "htKACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKACCloth(on root: SCNNode) {
        if root.childNode(withName: "htKACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKACBase(on root: SCNNode) {
        if root.childNode(withName: "htKACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKACShadow(on root: SCNNode) {
        if root.childNode(withName: "htKACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKACShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
