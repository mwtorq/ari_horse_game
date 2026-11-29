import SceneKit
import UIKit

/// Soft HT SoftGloveBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEGBlooms(on: root)
        addIEGStems(on: root)
        addIEGLeaves(on: root)
        addIEGBees(on: root)
        addIEGDew(on: root)
        addIEGGrass(on: root)
        addIEGButterfly(on: root)
        addIEGStone(on: root)
        addIEGSoil(on: root)
        addIEGCloth(on: root)
        addIEGBase(on: root)
        addIEGShadow(on: root)
        polishSoftGloveBrushMossCrestMaterials(on: root)
    }

    private static func addIEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEGStems(on root: SCNNode) {
        if root.childNode(withName: "htIEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEGBees(on root: SCNNode) {
        if root.childNode(withName: "htIEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEGDew(on root: SCNNode) {
        if root.childNode(withName: "htIEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEGStone(on root: SCNNode) {
        if root.childNode(withName: "htIEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEGBase(on root: SCNNode) {
        if root.childNode(withName: "htIEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
