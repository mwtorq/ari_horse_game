import SceneKit
import UIKit

/// Soft HT SoftExtractorSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtractorSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEVBlooms(on: root)
        addEEVStems(on: root)
        addEEVLeaves(on: root)
        addEEVBees(on: root)
        addEEVDew(on: root)
        addEEVGrass(on: root)
        addEEVButterfly(on: root)
        addEEVStone(on: root)
        addEEVSoil(on: root)
        addEEVCloth(on: root)
        addEEVBase(on: root)
        addEEVShadow(on: root)
        polishSoftExtractorSetMossCrestMaterials(on: root)
    }

    private static func addEEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtractorSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEVStems(on root: SCNNode) {
        if root.childNode(withName: "htEEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtractorSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtractorSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEVBees(on root: SCNNode) {
        if root.childNode(withName: "htEEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtractorSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEVDew(on root: SCNNode) {
        if root.childNode(withName: "htEEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtractorSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtractorSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtractorSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEVStone(on root: SCNNode) {
        if root.childNode(withName: "htEEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtractorSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softExtractorSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softExtractorSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEVBase(on root: SCNNode) {
        if root.childNode(withName: "htEEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softExtractorSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softExtractorSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtractorSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
