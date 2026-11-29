import SceneKit
import UIKit

/// Soft HT SoftFlushTrimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlushTrimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDELBlooms(on: root)
        addDELStems(on: root)
        addDELLeaves(on: root)
        addDELBees(on: root)
        addDELDew(on: root)
        addDELGrass(on: root)
        addDELButterfly(on: root)
        addDELStone(on: root)
        addDELSoil(on: root)
        addDELCloth(on: root)
        addDELBase(on: root)
        addDELShadow(on: root)
        polishSoftFlushTrimMossCrestMaterials(on: root)
    }

    private static func addDELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlushTrimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDELStems(on root: SCNNode) {
        if root.childNode(withName: "htDELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlushTrimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlushTrimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDELBees(on root: SCNNode) {
        if root.childNode(withName: "htDELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlushTrimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDELDew(on root: SCNNode) {
        if root.childNode(withName: "htDELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlushTrimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDELGrass(on root: SCNNode) {
        if root.childNode(withName: "htDELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlushTrimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlushTrimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDELStone(on root: SCNNode) {
        if root.childNode(withName: "htDELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlushTrimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDELSoil(on root: SCNNode) {
        if root.childNode(withName: "htDELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlushTrimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDELCloth(on root: SCNNode) {
        if root.childNode(withName: "htDELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlushTrimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDELBase(on root: SCNNode) {
        if root.childNode(withName: "htDELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlushTrimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDELShadow(on root: SCNNode) {
        if root.childNode(withName: "htDELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDELShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlushTrimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlushTrimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
