import SceneKit
import UIKit

/// Soft HT SoftLeafhopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafhopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNhwBlooms(on: root)
        addNhwStems(on: root)
        addNhwLeaves(on: root)
        addNhwBees(on: root)
        addNhwDew(on: root)
        addNhwGrass(on: root)
        addNhwButterfly(on: root)
        addNhwStone(on: root)
        addNhwSoil(on: root)
        addNhwCloth(on: root)
        addNhwBase(on: root)
        addNhwShadow(on: root)
        polishSoftLeafhopperMossCrestMaterials(on: root)
    }

    private static func addNhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafhopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhwStems(on root: SCNNode) {
        if root.childNode(withName: "htNhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafhopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafhopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNhwBees(on root: SCNNode) {
        if root.childNode(withName: "htNhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafhopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhwDew(on root: SCNNode) {
        if root.childNode(withName: "htNhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafhopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafhopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafhopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNhwStone(on root: SCNNode) {
        if root.childNode(withName: "htNhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafhopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeafhopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeafhopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhwBase(on root: SCNNode) {
        if root.childNode(withName: "htNhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeafhopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNhwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeafhopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafhopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
