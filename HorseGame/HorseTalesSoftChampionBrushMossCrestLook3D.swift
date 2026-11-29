import SceneKit
import UIKit

/// Soft HT SoftChampionBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBKBlooms(on: root)
        addJBKStems(on: root)
        addJBKLeaves(on: root)
        addJBKBees(on: root)
        addJBKDew(on: root)
        addJBKGrass(on: root)
        addJBKButterfly(on: root)
        addJBKStone(on: root)
        addJBKSoil(on: root)
        addJBKCloth(on: root)
        addJBKBase(on: root)
        addJBKShadow(on: root)
        polishSoftChampionBrushMossCrestMaterials(on: root)
    }

    private static func addJBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBKStems(on root: SCNNode) {
        if root.childNode(withName: "htJBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBKBees(on root: SCNNode) {
        if root.childNode(withName: "htJBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBKDew(on root: SCNNode) {
        if root.childNode(withName: "htJBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBKStone(on root: SCNNode) {
        if root.childNode(withName: "htJBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBKBase(on root: SCNNode) {
        if root.childNode(withName: "htJBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
