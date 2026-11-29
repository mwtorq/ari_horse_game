import SceneKit
import UIKit

/// Soft HT SoftBadgeBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMMBlooms(on: root)
        addJMMStems(on: root)
        addJMMLeaves(on: root)
        addJMMBees(on: root)
        addJMMDew(on: root)
        addJMMGrass(on: root)
        addJMMButterfly(on: root)
        addJMMStone(on: root)
        addJMMSoil(on: root)
        addJMMCloth(on: root)
        addJMMBase(on: root)
        addJMMShadow(on: root)
        polishSoftBadgeBrushMossCrestMaterials(on: root)
    }

    private static func addJMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMMStems(on root: SCNNode) {
        if root.childNode(withName: "htJMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMMBees(on root: SCNNode) {
        if root.childNode(withName: "htJMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMMDew(on root: SCNNode) {
        if root.childNode(withName: "htJMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMMStone(on root: SCNNode) {
        if root.childNode(withName: "htJMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMMBase(on root: SCNNode) {
        if root.childNode(withName: "htJMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
