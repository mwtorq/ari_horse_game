import SceneKit
import UIKit

/// Soft HT SoftSpoolBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBGBlooms(on: root)
        addKBGStems(on: root)
        addKBGLeaves(on: root)
        addKBGBees(on: root)
        addKBGDew(on: root)
        addKBGGrass(on: root)
        addKBGButterfly(on: root)
        addKBGStone(on: root)
        addKBGSoil(on: root)
        addKBGCloth(on: root)
        addKBGBase(on: root)
        addKBGShadow(on: root)
        polishSoftSpoolBrushMossCrestMaterials(on: root)
    }

    private static func addKBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBGStems(on root: SCNNode) {
        if root.childNode(withName: "htKBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBGBees(on root: SCNNode) {
        if root.childNode(withName: "htKBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBGDew(on root: SCNNode) {
        if root.childNode(withName: "htKBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBGStone(on root: SCNNode) {
        if root.childNode(withName: "htKBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBGBase(on root: SCNNode) {
        if root.childNode(withName: "htKBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
