import SceneKit
import UIKit

/// Soft HT SoftBasecoatCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasecoatCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPXBlooms(on: root)
        addEPXStems(on: root)
        addEPXLeaves(on: root)
        addEPXBees(on: root)
        addEPXDew(on: root)
        addEPXGrass(on: root)
        addEPXButterfly(on: root)
        addEPXStone(on: root)
        addEPXSoil(on: root)
        addEPXCloth(on: root)
        addEPXBase(on: root)
        addEPXShadow(on: root)
        polishSoftBasecoatCanMossCrestMaterials(on: root)
    }

    private static func addEPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasecoatCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPXStems(on root: SCNNode) {
        if root.childNode(withName: "htEPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasecoatCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasecoatCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPXBees(on root: SCNNode) {
        if root.childNode(withName: "htEPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasecoatCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPXDew(on root: SCNNode) {
        if root.childNode(withName: "htEPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasecoatCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasecoatCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasecoatCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPXStone(on root: SCNNode) {
        if root.childNode(withName: "htEPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasecoatCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasecoatCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasecoatCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPXBase(on root: SCNNode) {
        if root.childNode(withName: "htEPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasecoatCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasecoatCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasecoatCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
