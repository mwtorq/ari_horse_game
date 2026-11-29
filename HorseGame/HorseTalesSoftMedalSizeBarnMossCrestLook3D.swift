import SceneKit
import UIKit

/// Soft HT SoftMedalSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQNBlooms(on: root)
        addIQNStems(on: root)
        addIQNLeaves(on: root)
        addIQNBees(on: root)
        addIQNDew(on: root)
        addIQNGrass(on: root)
        addIQNButterfly(on: root)
        addIQNStone(on: root)
        addIQNSoil(on: root)
        addIQNCloth(on: root)
        addIQNBase(on: root)
        addIQNShadow(on: root)
        polishSoftMedalSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQNStems(on root: SCNNode) {
        if root.childNode(withName: "htIQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQNBees(on root: SCNNode) {
        if root.childNode(withName: "htIQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQNDew(on root: SCNNode) {
        if root.childNode(withName: "htIQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQNStone(on root: SCNNode) {
        if root.childNode(withName: "htIQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQNBase(on root: SCNNode) {
        if root.childNode(withName: "htIQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
