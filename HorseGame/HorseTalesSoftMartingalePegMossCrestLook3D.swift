import SceneKit
import UIKit

/// Soft HT SoftMartingalePegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingalePegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYGBlooms(on: root)
        addHYGStems(on: root)
        addHYGLeaves(on: root)
        addHYGBees(on: root)
        addHYGDew(on: root)
        addHYGGrass(on: root)
        addHYGButterfly(on: root)
        addHYGStone(on: root)
        addHYGSoil(on: root)
        addHYGCloth(on: root)
        addHYGBase(on: root)
        addHYGShadow(on: root)
        polishSoftMartingalePegMossCrestMaterials(on: root)
    }

    private static func addHYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingalePegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYGStems(on root: SCNNode) {
        if root.childNode(withName: "htHYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingalePegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingalePegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYGBees(on root: SCNNode) {
        if root.childNode(withName: "htHYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingalePegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYGDew(on root: SCNNode) {
        if root.childNode(withName: "htHYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingalePegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingalePegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingalePegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYGStone(on root: SCNNode) {
        if root.childNode(withName: "htHYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingalePegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingalePegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingalePegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYGBase(on root: SCNNode) {
        if root.childNode(withName: "htHYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingalePegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingalePegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingalePegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
