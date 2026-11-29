import SceneKit
import UIKit

/// Soft HT SoftCrownBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGIBlooms(on: root)
        addJGIStems(on: root)
        addJGILeaves(on: root)
        addJGIBees(on: root)
        addJGIDew(on: root)
        addJGIGrass(on: root)
        addJGIButterfly(on: root)
        addJGIStone(on: root)
        addJGISoil(on: root)
        addJGICloth(on: root)
        addJGIBase(on: root)
        addJGIShadow(on: root)
        polishSoftCrownBrushMossCrestMaterials(on: root)
    }

    private static func addJGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGIStems(on root: SCNNode) {
        if root.childNode(withName: "htJGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGIBees(on root: SCNNode) {
        if root.childNode(withName: "htJGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGIDew(on root: SCNNode) {
        if root.childNode(withName: "htJGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGIStone(on root: SCNNode) {
        if root.childNode(withName: "htJGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGISoil(on root: SCNNode) {
        if root.childNode(withName: "htJGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGICloth(on root: SCNNode) {
        if root.childNode(withName: "htJGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGIBase(on root: SCNNode) {
        if root.childNode(withName: "htJGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
