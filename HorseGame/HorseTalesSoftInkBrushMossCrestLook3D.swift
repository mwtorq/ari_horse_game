import SceneKit
import UIKit

/// Soft HT SoftInkBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLGBlooms(on: root)
        addJLGStems(on: root)
        addJLGLeaves(on: root)
        addJLGBees(on: root)
        addJLGDew(on: root)
        addJLGGrass(on: root)
        addJLGButterfly(on: root)
        addJLGStone(on: root)
        addJLGSoil(on: root)
        addJLGCloth(on: root)
        addJLGBase(on: root)
        addJLGShadow(on: root)
        polishSoftInkBrushMossCrestMaterials(on: root)
    }

    private static func addJLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLGStems(on root: SCNNode) {
        if root.childNode(withName: "htJLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLGBees(on root: SCNNode) {
        if root.childNode(withName: "htJLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLGDew(on root: SCNNode) {
        if root.childNode(withName: "htJLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLGStone(on root: SCNNode) {
        if root.childNode(withName: "htJLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLGBase(on root: SCNNode) {
        if root.childNode(withName: "htJLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
