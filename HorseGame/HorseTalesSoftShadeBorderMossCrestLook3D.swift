import SceneKit
import UIKit

/// Soft HT SoftShadeBorderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadeBorderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQQBlooms(on: root)
        addAQQStems(on: root)
        addAQQLeaves(on: root)
        addAQQBees(on: root)
        addAQQDew(on: root)
        addAQQGrass(on: root)
        addAQQButterfly(on: root)
        addAQQStone(on: root)
        addAQQSoil(on: root)
        addAQQCloth(on: root)
        addAQQBase(on: root)
        addAQQShadow(on: root)
        polishSoftShadeBorderMossCrestMaterials(on: root)
    }

    private static func addAQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadeBorderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQQStems(on root: SCNNode) {
        if root.childNode(withName: "htAQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadeBorderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadeBorderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQQBees(on root: SCNNode) {
        if root.childNode(withName: "htAQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadeBorderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQQDew(on root: SCNNode) {
        if root.childNode(withName: "htAQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadeBorderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadeBorderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadeBorderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQQStone(on root: SCNNode) {
        if root.childNode(withName: "htAQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadeBorderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadeBorderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadeBorderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQQBase(on root: SCNNode) {
        if root.childNode(withName: "htAQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadeBorderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadeBorderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadeBorderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
