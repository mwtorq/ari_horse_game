import SceneKit
import UIKit

/// Soft HT SoftPurslaneBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurslaneBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPrbBlooms(on: root)
        addPrbStems(on: root)
        addPrbLeaves(on: root)
        addPrbBees(on: root)
        addPrbDew(on: root)
        addPrbGrass(on: root)
        addPrbButterfly(on: root)
        addPrbStone(on: root)
        addPrbSoil(on: root)
        addPrbCloth(on: root)
        addPrbBase(on: root)
        addPrbShadow(on: root)
        polishSoftPurslaneBloomMaterials(on: root)
    }

    private static func addPrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurslaneBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrbStems(on root: SCNNode) {
        if root.childNode(withName: "htPrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurslaneBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurslaneBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrbBees(on root: SCNNode) {
        if root.childNode(withName: "htPrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurslaneBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrbDew(on root: SCNNode) {
        if root.childNode(withName: "htPrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurslaneBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurslaneBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurslaneBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrbStone(on root: SCNNode) {
        if root.childNode(withName: "htPrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurslaneBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrbBase(on root: SCNNode) {
        if root.childNode(withName: "htPrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurslaneBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
