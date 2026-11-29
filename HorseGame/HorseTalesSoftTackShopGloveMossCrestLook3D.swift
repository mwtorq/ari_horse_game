import SceneKit
import UIKit

/// Soft HT SoftTackShopGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHARBlooms(on: root)
        addHARStems(on: root)
        addHARLeaves(on: root)
        addHARBees(on: root)
        addHARDew(on: root)
        addHARGrass(on: root)
        addHARButterfly(on: root)
        addHARStone(on: root)
        addHARSoil(on: root)
        addHARCloth(on: root)
        addHARBase(on: root)
        addHARShadow(on: root)
        polishSoftTackShopGloveMossCrestMaterials(on: root)
    }

    private static func addHARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHARStems(on root: SCNNode) {
        if root.childNode(withName: "htHARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHARBees(on root: SCNNode) {
        if root.childNode(withName: "htHARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHARDew(on root: SCNNode) {
        if root.childNode(withName: "htHARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHARGrass(on root: SCNNode) {
        if root.childNode(withName: "htHARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHARStone(on root: SCNNode) {
        if root.childNode(withName: "htHARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHARSoil(on root: SCNNode) {
        if root.childNode(withName: "htHARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHARCloth(on root: SCNNode) {
        if root.childNode(withName: "htHARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHARBase(on root: SCNNode) {
        if root.childNode(withName: "htHARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHARShadow(on root: SCNNode) {
        if root.childNode(withName: "htHARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHARShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
