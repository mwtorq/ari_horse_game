import SceneKit
import UIKit

/// Soft HT SoftOxBowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxBowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZGBlooms(on: root)
        addBZGStems(on: root)
        addBZGLeaves(on: root)
        addBZGBees(on: root)
        addBZGDew(on: root)
        addBZGGrass(on: root)
        addBZGButterfly(on: root)
        addBZGStone(on: root)
        addBZGSoil(on: root)
        addBZGCloth(on: root)
        addBZGBase(on: root)
        addBZGShadow(on: root)
        polishSoftOxBowMossCrestMaterials(on: root)
    }

    private static func addBZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxBowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZGStems(on root: SCNNode) {
        if root.childNode(withName: "htBZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxBowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxBowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZGBees(on root: SCNNode) {
        if root.childNode(withName: "htBZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxBowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZGDew(on root: SCNNode) {
        if root.childNode(withName: "htBZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxBowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxBowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxBowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZGStone(on root: SCNNode) {
        if root.childNode(withName: "htBZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxBowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOxBowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOxBowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZGBase(on root: SCNNode) {
        if root.childNode(withName: "htBZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOxBowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOxBowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxBowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
