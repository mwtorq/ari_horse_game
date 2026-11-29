import SceneKit
import UIKit

/// Soft HT SoftGravelBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGravelBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDimBlooms(on: root)
        addDimStems(on: root)
        addDimLeaves(on: root)
        addDimBees(on: root)
        addDimDew(on: root)
        addDimGrass(on: root)
        addDimButterfly(on: root)
        addDimStone(on: root)
        addDimSoil(on: root)
        addDimCloth(on: root)
        addDimBase(on: root)
        addDimShadow(on: root)
        polishSoftGravelBarMossCrestMaterials(on: root)
    }

    private static func addDimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGravelBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDimStems(on root: SCNNode) {
        if root.childNode(withName: "htDimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGravelBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGravelBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDimBees(on root: SCNNode) {
        if root.childNode(withName: "htDimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGravelBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDimDew(on root: SCNNode) {
        if root.childNode(withName: "htDimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGravelBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDimGrass(on root: SCNNode) {
        if root.childNode(withName: "htDimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGravelBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGravelBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDimStone(on root: SCNNode) {
        if root.childNode(withName: "htDimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGravelBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDimSoil(on root: SCNNode) {
        if root.childNode(withName: "htDimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravelBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDimCloth(on root: SCNNode) {
        if root.childNode(withName: "htDimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravelBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDimBase(on root: SCNNode) {
        if root.childNode(withName: "htDimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravelBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDimShadow(on root: SCNNode) {
        if root.childNode(withName: "htDimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDimShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravelBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGravelBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
