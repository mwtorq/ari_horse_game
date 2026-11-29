import SceneKit
import UIKit

/// Soft HT SoftMixingCupGradMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixingCupGradMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPNBlooms(on: root)
        addEPNStems(on: root)
        addEPNLeaves(on: root)
        addEPNBees(on: root)
        addEPNDew(on: root)
        addEPNGrass(on: root)
        addEPNButterfly(on: root)
        addEPNStone(on: root)
        addEPNSoil(on: root)
        addEPNCloth(on: root)
        addEPNBase(on: root)
        addEPNShadow(on: root)
        polishSoftMixingCupGradMossCrestMaterials(on: root)
    }

    private static func addEPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixingCupGradMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPNStems(on root: SCNNode) {
        if root.childNode(withName: "htEPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixingCupGradMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixingCupGradMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPNBees(on root: SCNNode) {
        if root.childNode(withName: "htEPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixingCupGradMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPNDew(on root: SCNNode) {
        if root.childNode(withName: "htEPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixingCupGradMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixingCupGradMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixingCupGradMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPNStone(on root: SCNNode) {
        if root.childNode(withName: "htEPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixingCupGradMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingCupGradMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingCupGradMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPNBase(on root: SCNNode) {
        if root.childNode(withName: "htEPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingCupGradMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingCupGradMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixingCupGradMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
