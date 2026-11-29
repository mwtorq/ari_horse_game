import SceneKit
import UIKit

/// Soft HT SoftSteelRuleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteelRuleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYUBlooms(on: root)
        addCYUStems(on: root)
        addCYULeaves(on: root)
        addCYUBees(on: root)
        addCYUDew(on: root)
        addCYUGrass(on: root)
        addCYUButterfly(on: root)
        addCYUStone(on: root)
        addCYUSoil(on: root)
        addCYUCloth(on: root)
        addCYUBase(on: root)
        addCYUShadow(on: root)
        polishSoftSteelRuleMossCrestMaterials(on: root)
    }

    private static func addCYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteelRuleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYUStems(on root: SCNNode) {
        if root.childNode(withName: "htCYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteelRuleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteelRuleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYUBees(on root: SCNNode) {
        if root.childNode(withName: "htCYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteelRuleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYUDew(on root: SCNNode) {
        if root.childNode(withName: "htCYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteelRuleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteelRuleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteelRuleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYUStone(on root: SCNNode) {
        if root.childNode(withName: "htCYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteelRuleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSteelRuleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSteelRuleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYUBase(on root: SCNNode) {
        if root.childNode(withName: "htCYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSteelRuleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSteelRuleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteelRuleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
