import SceneKit
import UIKit

/// Soft HT SoftPullingCombBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPullingCombBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFXBlooms(on: root)
        addFFXStems(on: root)
        addFFXLeaves(on: root)
        addFFXBees(on: root)
        addFFXDew(on: root)
        addFFXGrass(on: root)
        addFFXButterfly(on: root)
        addFFXStone(on: root)
        addFFXSoil(on: root)
        addFFXCloth(on: root)
        addFFXBase(on: root)
        addFFXShadow(on: root)
        polishSoftPullingCombBarnMossCrestMaterials(on: root)
    }

    private static func addFFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPullingCombBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFXStems(on root: SCNNode) {
        if root.childNode(withName: "htFFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPullingCombBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPullingCombBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFXBees(on root: SCNNode) {
        if root.childNode(withName: "htFFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPullingCombBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFXDew(on root: SCNNode) {
        if root.childNode(withName: "htFFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPullingCombBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPullingCombBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPullingCombBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFXStone(on root: SCNNode) {
        if root.childNode(withName: "htFFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPullingCombBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPullingCombBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPullingCombBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFXBase(on root: SCNNode) {
        if root.childNode(withName: "htFFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPullingCombBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPullingCombBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPullingCombBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
