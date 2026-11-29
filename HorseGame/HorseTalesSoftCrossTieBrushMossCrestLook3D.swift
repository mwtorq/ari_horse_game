import SceneKit
import UIKit

/// Soft HT SoftCrossTieBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDGBlooms(on: root)
        addHDGStems(on: root)
        addHDGLeaves(on: root)
        addHDGBees(on: root)
        addHDGDew(on: root)
        addHDGGrass(on: root)
        addHDGButterfly(on: root)
        addHDGStone(on: root)
        addHDGSoil(on: root)
        addHDGCloth(on: root)
        addHDGBase(on: root)
        addHDGShadow(on: root)
        polishSoftCrossTieBrushMossCrestMaterials(on: root)
    }

    private static func addHDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDGStems(on root: SCNNode) {
        if root.childNode(withName: "htHDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDGBees(on root: SCNNode) {
        if root.childNode(withName: "htHDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDGDew(on root: SCNNode) {
        if root.childNode(withName: "htHDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDGStone(on root: SCNNode) {
        if root.childNode(withName: "htHDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDGBase(on root: SCNNode) {
        if root.childNode(withName: "htHDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
