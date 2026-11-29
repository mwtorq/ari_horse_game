import SceneKit
import UIKit

/// Soft HT SoftSwamphenPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwamphenPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNYBlooms(on: root)
        addBNYStems(on: root)
        addBNYLeaves(on: root)
        addBNYBees(on: root)
        addBNYDew(on: root)
        addBNYGrass(on: root)
        addBNYButterfly(on: root)
        addBNYStone(on: root)
        addBNYSoil(on: root)
        addBNYCloth(on: root)
        addBNYBase(on: root)
        addBNYShadow(on: root)
        polishSoftSwamphenPenMossCrestMaterials(on: root)
    }

    private static func addBNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwamphenPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNYStems(on root: SCNNode) {
        if root.childNode(withName: "htBNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwamphenPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwamphenPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNYBees(on root: SCNNode) {
        if root.childNode(withName: "htBNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwamphenPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNYDew(on root: SCNNode) {
        if root.childNode(withName: "htBNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwamphenPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwamphenPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwamphenPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNYStone(on root: SCNNode) {
        if root.childNode(withName: "htBNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwamphenPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwamphenPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwamphenPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNYBase(on root: SCNNode) {
        if root.childNode(withName: "htBNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwamphenPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwamphenPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwamphenPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
