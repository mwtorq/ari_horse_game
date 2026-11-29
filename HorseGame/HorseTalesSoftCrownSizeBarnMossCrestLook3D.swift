import SceneKit
import UIKit

/// Soft HT SoftCrownSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGNBlooms(on: root)
        addJGNStems(on: root)
        addJGNLeaves(on: root)
        addJGNBees(on: root)
        addJGNDew(on: root)
        addJGNGrass(on: root)
        addJGNButterfly(on: root)
        addJGNStone(on: root)
        addJGNSoil(on: root)
        addJGNCloth(on: root)
        addJGNBase(on: root)
        addJGNShadow(on: root)
        polishSoftCrownSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGNStems(on root: SCNNode) {
        if root.childNode(withName: "htJGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGNBees(on root: SCNNode) {
        if root.childNode(withName: "htJGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGNDew(on root: SCNNode) {
        if root.childNode(withName: "htJGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGNStone(on root: SCNNode) {
        if root.childNode(withName: "htJGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGNBase(on root: SCNNode) {
        if root.childNode(withName: "htJGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
