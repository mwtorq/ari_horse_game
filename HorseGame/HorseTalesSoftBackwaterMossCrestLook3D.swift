import SceneKit
import UIKit

/// Soft HT SoftBackwaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackwaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHimBlooms(on: root)
        addHimStems(on: root)
        addHimLeaves(on: root)
        addHimBees(on: root)
        addHimDew(on: root)
        addHimGrass(on: root)
        addHimButterfly(on: root)
        addHimStone(on: root)
        addHimSoil(on: root)
        addHimCloth(on: root)
        addHimBase(on: root)
        addHimShadow(on: root)
        polishSoftBackwaterMossCrestMaterials(on: root)
    }

    private static func addHimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackwaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHimStems(on root: SCNNode) {
        if root.childNode(withName: "htHimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackwaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackwaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHimBees(on root: SCNNode) {
        if root.childNode(withName: "htHimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackwaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHimDew(on root: SCNNode) {
        if root.childNode(withName: "htHimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackwaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHimGrass(on root: SCNNode) {
        if root.childNode(withName: "htHimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackwaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackwaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHimStone(on root: SCNNode) {
        if root.childNode(withName: "htHimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackwaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHimSoil(on root: SCNNode) {
        if root.childNode(withName: "htHimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackwaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHimCloth(on root: SCNNode) {
        if root.childNode(withName: "htHimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackwaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHimBase(on root: SCNNode) {
        if root.childNode(withName: "htHimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackwaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHimShadow(on root: SCNNode) {
        if root.childNode(withName: "htHimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHimShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackwaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackwaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
