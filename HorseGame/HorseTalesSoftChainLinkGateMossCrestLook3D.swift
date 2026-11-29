import SceneKit
import UIKit

/// Soft HT SoftChainLinkGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainLinkGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWYBlooms(on: root)
        addFWYStems(on: root)
        addFWYLeaves(on: root)
        addFWYBees(on: root)
        addFWYDew(on: root)
        addFWYGrass(on: root)
        addFWYButterfly(on: root)
        addFWYStone(on: root)
        addFWYSoil(on: root)
        addFWYCloth(on: root)
        addFWYBase(on: root)
        addFWYShadow(on: root)
        polishSoftChainLinkGateMossCrestMaterials(on: root)
    }

    private static func addFWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainLinkGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWYStems(on root: SCNNode) {
        if root.childNode(withName: "htFWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainLinkGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainLinkGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWYBees(on root: SCNNode) {
        if root.childNode(withName: "htFWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainLinkGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWYDew(on root: SCNNode) {
        if root.childNode(withName: "htFWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainLinkGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainLinkGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainLinkGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWYStone(on root: SCNNode) {
        if root.childNode(withName: "htFWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainLinkGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChainLinkGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChainLinkGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWYBase(on root: SCNNode) {
        if root.childNode(withName: "htFWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChainLinkGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChainLinkGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainLinkGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
