import SceneKit
import UIKit

/// Soft HT SoftImpressionPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpressionPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZOBlooms(on: root)
        addEZOStems(on: root)
        addEZOLeaves(on: root)
        addEZOBees(on: root)
        addEZODew(on: root)
        addEZOGrass(on: root)
        addEZOButterfly(on: root)
        addEZOStone(on: root)
        addEZOSoil(on: root)
        addEZOCloth(on: root)
        addEZOBase(on: root)
        addEZOShadow(on: root)
        polishSoftImpressionPadMossCrestMaterials(on: root)
    }

    private static func addEZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpressionPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZOStems(on root: SCNNode) {
        if root.childNode(withName: "htEZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpressionPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpressionPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZOBees(on root: SCNNode) {
        if root.childNode(withName: "htEZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpressionPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZODew(on root: SCNNode) {
        if root.childNode(withName: "htEZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpressionPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpressionPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpressionPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZOStone(on root: SCNNode) {
        if root.childNode(withName: "htEZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpressionPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softImpressionPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softImpressionPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZOBase(on root: SCNNode) {
        if root.childNode(withName: "htEZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softImpressionPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softImpressionPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpressionPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
