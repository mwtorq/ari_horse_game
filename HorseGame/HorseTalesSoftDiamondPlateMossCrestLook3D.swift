import SceneKit
import UIKit

/// Soft HT SoftDiamondPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUIBlooms(on: root)
        addCUIStems(on: root)
        addCUILeaves(on: root)
        addCUIBees(on: root)
        addCUIDew(on: root)
        addCUIGrass(on: root)
        addCUIButterfly(on: root)
        addCUIStone(on: root)
        addCUISoil(on: root)
        addCUICloth(on: root)
        addCUIBase(on: root)
        addCUIShadow(on: root)
        polishSoftDiamondPlateMossCrestMaterials(on: root)
    }

    private static func addCUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUIStems(on root: SCNNode) {
        if root.childNode(withName: "htCUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUIBees(on root: SCNNode) {
        if root.childNode(withName: "htCUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUIDew(on root: SCNNode) {
        if root.childNode(withName: "htCUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUIStone(on root: SCNNode) {
        if root.childNode(withName: "htCUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUISoil(on root: SCNNode) {
        if root.childNode(withName: "htCUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiamondPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUICloth(on root: SCNNode) {
        if root.childNode(withName: "htCUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiamondPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUIBase(on root: SCNNode) {
        if root.childNode(withName: "htCUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiamondPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiamondPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
