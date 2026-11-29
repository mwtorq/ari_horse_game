import SceneKit
import UIKit

/// Soft HT SoftTubeBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRKBlooms(on: root)
        addJRKStems(on: root)
        addJRKLeaves(on: root)
        addJRKBees(on: root)
        addJRKDew(on: root)
        addJRKGrass(on: root)
        addJRKButterfly(on: root)
        addJRKStone(on: root)
        addJRKSoil(on: root)
        addJRKCloth(on: root)
        addJRKBase(on: root)
        addJRKShadow(on: root)
        polishSoftTubeBrushMossCrestMaterials(on: root)
    }

    private static func addJRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRKStems(on root: SCNNode) {
        if root.childNode(withName: "htJRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRKBees(on root: SCNNode) {
        if root.childNode(withName: "htJRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRKDew(on root: SCNNode) {
        if root.childNode(withName: "htJRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRKStone(on root: SCNNode) {
        if root.childNode(withName: "htJRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRKBase(on root: SCNNode) {
        if root.childNode(withName: "htJRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
