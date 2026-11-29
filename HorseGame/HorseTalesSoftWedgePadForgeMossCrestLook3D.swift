import SceneKit
import UIKit

/// Soft HT SoftWedgePadForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWedgePadForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZPBlooms(on: root)
        addEZPStems(on: root)
        addEZPLeaves(on: root)
        addEZPBees(on: root)
        addEZPDew(on: root)
        addEZPGrass(on: root)
        addEZPButterfly(on: root)
        addEZPStone(on: root)
        addEZPSoil(on: root)
        addEZPCloth(on: root)
        addEZPBase(on: root)
        addEZPShadow(on: root)
        polishSoftWedgePadForgeMossCrestMaterials(on: root)
    }

    private static func addEZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWedgePadForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZPStems(on root: SCNNode) {
        if root.childNode(withName: "htEZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWedgePadForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWedgePadForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZPBees(on root: SCNNode) {
        if root.childNode(withName: "htEZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWedgePadForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZPDew(on root: SCNNode) {
        if root.childNode(withName: "htEZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWedgePadForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWedgePadForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWedgePadForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZPStone(on root: SCNNode) {
        if root.childNode(withName: "htEZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWedgePadForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWedgePadForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWedgePadForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZPBase(on root: SCNNode) {
        if root.childNode(withName: "htEZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWedgePadForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWedgePadForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWedgePadForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
