import SceneKit
import UIKit

/// Soft HT SoftChainLubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainLubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTGBlooms(on: root)
        addCTGStems(on: root)
        addCTGLeaves(on: root)
        addCTGBees(on: root)
        addCTGDew(on: root)
        addCTGGrass(on: root)
        addCTGButterfly(on: root)
        addCTGStone(on: root)
        addCTGSoil(on: root)
        addCTGCloth(on: root)
        addCTGBase(on: root)
        addCTGShadow(on: root)
        polishSoftChainLubeMossCrestMaterials(on: root)
    }

    private static func addCTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainLubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTGStems(on root: SCNNode) {
        if root.childNode(withName: "htCTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainLubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainLubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTGBees(on root: SCNNode) {
        if root.childNode(withName: "htCTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainLubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTGDew(on root: SCNNode) {
        if root.childNode(withName: "htCTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainLubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainLubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainLubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTGStone(on root: SCNNode) {
        if root.childNode(withName: "htCTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainLubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainLubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainLubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTGBase(on root: SCNNode) {
        if root.childNode(withName: "htCTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainLubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainLubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainLubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
