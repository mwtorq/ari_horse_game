import SceneKit
import UIKit

/// Soft HT SoftApronHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApronHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDGBlooms(on: root)
        addCDGStems(on: root)
        addCDGLeaves(on: root)
        addCDGBees(on: root)
        addCDGDew(on: root)
        addCDGGrass(on: root)
        addCDGButterfly(on: root)
        addCDGStone(on: root)
        addCDGSoil(on: root)
        addCDGCloth(on: root)
        addCDGBase(on: root)
        addCDGShadow(on: root)
        polishSoftApronHookMossCrestMaterials(on: root)
    }

    private static func addCDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softApronHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDGStems(on root: SCNNode) {
        if root.childNode(withName: "htCDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softApronHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softApronHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDGBees(on root: SCNNode) {
        if root.childNode(withName: "htCDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softApronHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDGDew(on root: SCNNode) {
        if root.childNode(withName: "htCDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softApronHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softApronHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softApronHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDGStone(on root: SCNNode) {
        if root.childNode(withName: "htCDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softApronHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDGBase(on root: SCNNode) {
        if root.childNode(withName: "htCDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApronHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
