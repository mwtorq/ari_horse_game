import SceneKit
import UIKit

/// Soft HT SoftFlexBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlexBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAIBlooms(on: root)
        addFAIStems(on: root)
        addFAILeaves(on: root)
        addFAIBees(on: root)
        addFAIDew(on: root)
        addFAIGrass(on: root)
        addFAIButterfly(on: root)
        addFAIStone(on: root)
        addFAISoil(on: root)
        addFAICloth(on: root)
        addFAIBase(on: root)
        addFAIShadow(on: root)
        polishSoftFlexBootForgeMossCrestMaterials(on: root)
    }

    private static func addFAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlexBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAIStems(on root: SCNNode) {
        if root.childNode(withName: "htFAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlexBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlexBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAIBees(on root: SCNNode) {
        if root.childNode(withName: "htFAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlexBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAIDew(on root: SCNNode) {
        if root.childNode(withName: "htFAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlexBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlexBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlexBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAIStone(on root: SCNNode) {
        if root.childNode(withName: "htFAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlexBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAISoil(on root: SCNNode) {
        if root.childNode(withName: "htFAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlexBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAICloth(on root: SCNNode) {
        if root.childNode(withName: "htFAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlexBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAIBase(on root: SCNNode) {
        if root.childNode(withName: "htFAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlexBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlexBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlexBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
