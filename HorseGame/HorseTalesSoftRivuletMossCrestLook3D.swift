import SceneKit
import UIKit

/// Soft HT SoftRivuletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRivuletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZimBlooms(on: root)
        addZimStems(on: root)
        addZimLeaves(on: root)
        addZimBees(on: root)
        addZimDew(on: root)
        addZimGrass(on: root)
        addZimButterfly(on: root)
        addZimStone(on: root)
        addZimSoil(on: root)
        addZimCloth(on: root)
        addZimBase(on: root)
        addZimShadow(on: root)
        polishSoftRivuletMossCrestMaterials(on: root)
    }

    private static func addZimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRivuletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZimStems(on root: SCNNode) {
        if root.childNode(withName: "htZimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRivuletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRivuletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZimBees(on root: SCNNode) {
        if root.childNode(withName: "htZimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRivuletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZimDew(on root: SCNNode) {
        if root.childNode(withName: "htZimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRivuletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZimGrass(on root: SCNNode) {
        if root.childNode(withName: "htZimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRivuletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRivuletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZimStone(on root: SCNNode) {
        if root.childNode(withName: "htZimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRivuletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZimSoil(on root: SCNNode) {
        if root.childNode(withName: "htZimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivuletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZimCloth(on root: SCNNode) {
        if root.childNode(withName: "htZimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivuletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZimBase(on root: SCNNode) {
        if root.childNode(withName: "htZimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivuletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZimShadow(on root: SCNNode) {
        if root.childNode(withName: "htZimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZimShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivuletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRivuletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
