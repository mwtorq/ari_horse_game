import SceneKit
import UIKit

/// Soft HT SoftShieldBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOYBlooms(on: root)
        addJOYStems(on: root)
        addJOYLeaves(on: root)
        addJOYBees(on: root)
        addJOYDew(on: root)
        addJOYGrass(on: root)
        addJOYButterfly(on: root)
        addJOYStone(on: root)
        addJOYSoil(on: root)
        addJOYCloth(on: root)
        addJOYBase(on: root)
        addJOYShadow(on: root)
        polishSoftShieldBrushMossCrestMaterials(on: root)
    }

    private static func addJOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOYStems(on root: SCNNode) {
        if root.childNode(withName: "htJOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOYBees(on root: SCNNode) {
        if root.childNode(withName: "htJOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOYDew(on root: SCNNode) {
        if root.childNode(withName: "htJOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOYStone(on root: SCNNode) {
        if root.childNode(withName: "htJOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOYBase(on root: SCNNode) {
        if root.childNode(withName: "htJOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
