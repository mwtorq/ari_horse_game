import SceneKit
import UIKit

/// Soft HT SoftAppleRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAppleRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJWBlooms(on: root)
        addAJWStems(on: root)
        addAJWLeaves(on: root)
        addAJWBees(on: root)
        addAJWDew(on: root)
        addAJWGrass(on: root)
        addAJWButterfly(on: root)
        addAJWStone(on: root)
        addAJWSoil(on: root)
        addAJWCloth(on: root)
        addAJWBase(on: root)
        addAJWShadow(on: root)
        polishSoftAppleRowMossCrestMaterials(on: root)
    }

    private static func addAJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAppleRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJWStems(on root: SCNNode) {
        if root.childNode(withName: "htAJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAppleRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAppleRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJWBees(on root: SCNNode) {
        if root.childNode(withName: "htAJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAppleRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJWDew(on root: SCNNode) {
        if root.childNode(withName: "htAJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAppleRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAppleRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAppleRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJWStone(on root: SCNNode) {
        if root.childNode(withName: "htAJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAppleRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJWBase(on root: SCNNode) {
        if root.childNode(withName: "htAJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAppleRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
