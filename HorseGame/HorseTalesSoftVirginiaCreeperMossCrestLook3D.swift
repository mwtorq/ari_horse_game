import SceneKit
import UIKit

/// Soft HT SoftVirginiaCreeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVirginiaCreeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRlwBlooms(on: root)
        addRlwStems(on: root)
        addRlwLeaves(on: root)
        addRlwBees(on: root)
        addRlwDew(on: root)
        addRlwGrass(on: root)
        addRlwButterfly(on: root)
        addRlwStone(on: root)
        addRlwSoil(on: root)
        addRlwCloth(on: root)
        addRlwBase(on: root)
        addRlwShadow(on: root)
        polishSoftVirginiaCreeperMossCrestMaterials(on: root)
    }

    private static func addRlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVirginiaCreeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRlwStems(on root: SCNNode) {
        if root.childNode(withName: "htRlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVirginiaCreeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVirginiaCreeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRlwBees(on root: SCNNode) {
        if root.childNode(withName: "htRlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVirginiaCreeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRlwDew(on root: SCNNode) {
        if root.childNode(withName: "htRlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVirginiaCreeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVirginiaCreeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVirginiaCreeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRlwStone(on root: SCNNode) {
        if root.childNode(withName: "htRlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVirginiaCreeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVirginiaCreeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVirginiaCreeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRlwBase(on root: SCNNode) {
        if root.childNode(withName: "htRlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVirginiaCreeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRlwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVirginiaCreeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVirginiaCreeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
