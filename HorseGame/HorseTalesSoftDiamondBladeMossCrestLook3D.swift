import SceneKit
import UIKit

/// Soft HT SoftDiamondBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJWBlooms(on: root)
        addDJWStems(on: root)
        addDJWLeaves(on: root)
        addDJWBees(on: root)
        addDJWDew(on: root)
        addDJWGrass(on: root)
        addDJWButterfly(on: root)
        addDJWStone(on: root)
        addDJWSoil(on: root)
        addDJWCloth(on: root)
        addDJWBase(on: root)
        addDJWShadow(on: root)
        polishSoftDiamondBladeMossCrestMaterials(on: root)
    }

    private static func addDJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJWStems(on root: SCNNode) {
        if root.childNode(withName: "htDJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJWBees(on root: SCNNode) {
        if root.childNode(withName: "htDJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJWDew(on root: SCNNode) {
        if root.childNode(withName: "htDJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJWStone(on root: SCNNode) {
        if root.childNode(withName: "htDJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiamondBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiamondBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJWBase(on root: SCNNode) {
        if root.childNode(withName: "htDJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiamondBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiamondBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
