import SceneKit
import UIKit

/// Soft HT SoftHeadBumperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadBumperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUIBlooms(on: root)
        addAUIStems(on: root)
        addAUILeaves(on: root)
        addAUIBees(on: root)
        addAUIDew(on: root)
        addAUIGrass(on: root)
        addAUIButterfly(on: root)
        addAUIStone(on: root)
        addAUISoil(on: root)
        addAUICloth(on: root)
        addAUIBase(on: root)
        addAUIShadow(on: root)
        polishSoftHeadBumperMossCrestMaterials(on: root)
    }

    private static func addAUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadBumperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUIStems(on root: SCNNode) {
        if root.childNode(withName: "htAUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadBumperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadBumperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUIBees(on root: SCNNode) {
        if root.childNode(withName: "htAUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadBumperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUIDew(on root: SCNNode) {
        if root.childNode(withName: "htAUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadBumperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadBumperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadBumperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUIStone(on root: SCNNode) {
        if root.childNode(withName: "htAUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadBumperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUISoil(on root: SCNNode) {
        if root.childNode(withName: "htAUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeadBumperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUICloth(on root: SCNNode) {
        if root.childNode(withName: "htAUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeadBumperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUIBase(on root: SCNNode) {
        if root.childNode(withName: "htAUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeadBumperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeadBumperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadBumperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
