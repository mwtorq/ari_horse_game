import SceneKit
import UIKit

/// Soft HT SoftStableSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFYBlooms(on: root)
        addBFYStems(on: root)
        addBFYLeaves(on: root)
        addBFYBees(on: root)
        addBFYDew(on: root)
        addBFYGrass(on: root)
        addBFYButterfly(on: root)
        addBFYStone(on: root)
        addBFYSoil(on: root)
        addBFYCloth(on: root)
        addBFYBase(on: root)
        addBFYShadow(on: root)
        polishSoftStableSprayMossCrestMaterials(on: root)
    }

    private static func addBFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFYStems(on root: SCNNode) {
        if root.childNode(withName: "htBFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFYBees(on root: SCNNode) {
        if root.childNode(withName: "htBFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFYDew(on root: SCNNode) {
        if root.childNode(withName: "htBFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFYStone(on root: SCNNode) {
        if root.childNode(withName: "htBFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFYBase(on root: SCNNode) {
        if root.childNode(withName: "htBFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
