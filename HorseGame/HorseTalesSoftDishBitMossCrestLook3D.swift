import SceneKit
import UIKit

/// Soft HT SoftDishBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDishBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFGBlooms(on: root)
        addDFGStems(on: root)
        addDFGLeaves(on: root)
        addDFGBees(on: root)
        addDFGDew(on: root)
        addDFGGrass(on: root)
        addDFGButterfly(on: root)
        addDFGStone(on: root)
        addDFGSoil(on: root)
        addDFGCloth(on: root)
        addDFGBase(on: root)
        addDFGShadow(on: root)
        polishSoftDishBitMossCrestMaterials(on: root)
    }

    private static func addDFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDishBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFGStems(on root: SCNNode) {
        if root.childNode(withName: "htDFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDishBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDishBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFGBees(on root: SCNNode) {
        if root.childNode(withName: "htDFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDishBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFGDew(on root: SCNNode) {
        if root.childNode(withName: "htDFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDishBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDishBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDishBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFGStone(on root: SCNNode) {
        if root.childNode(withName: "htDFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDishBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDishBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDishBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFGBase(on root: SCNNode) {
        if root.childNode(withName: "htDFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDishBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDishBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDishBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
