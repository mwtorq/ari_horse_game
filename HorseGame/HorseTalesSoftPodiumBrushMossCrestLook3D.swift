import SceneKit
import UIKit

/// Soft HT SoftPodiumBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYYBlooms(on: root)
        addIYYStems(on: root)
        addIYYLeaves(on: root)
        addIYYBees(on: root)
        addIYYDew(on: root)
        addIYYGrass(on: root)
        addIYYButterfly(on: root)
        addIYYStone(on: root)
        addIYYSoil(on: root)
        addIYYCloth(on: root)
        addIYYBase(on: root)
        addIYYShadow(on: root)
        polishSoftPodiumBrushMossCrestMaterials(on: root)
    }

    private static func addIYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYYStems(on root: SCNNode) {
        if root.childNode(withName: "htIYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYYBees(on root: SCNNode) {
        if root.childNode(withName: "htIYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYYDew(on root: SCNNode) {
        if root.childNode(withName: "htIYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYYStone(on root: SCNNode) {
        if root.childNode(withName: "htIYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYYBase(on root: SCNNode) {
        if root.childNode(withName: "htIYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
