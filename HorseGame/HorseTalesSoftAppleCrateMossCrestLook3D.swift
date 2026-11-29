import SceneKit
import UIKit

/// Soft HT SoftAppleCrateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAppleCrateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAtjBlooms(on: root)
        addAtjStems(on: root)
        addAtjLeaves(on: root)
        addAtjBees(on: root)
        addAtjDew(on: root)
        addAtjGrass(on: root)
        addAtjButterfly(on: root)
        addAtjStone(on: root)
        addAtjSoil(on: root)
        addAtjCloth(on: root)
        addAtjBase(on: root)
        addAtjShadow(on: root)
        polishSoftAppleCrateMossCrestMaterials(on: root)
    }

    private static func addAtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAppleCrateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtjStems(on root: SCNNode) {
        if root.childNode(withName: "htAtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAppleCrateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAppleCrateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAtjBees(on root: SCNNode) {
        if root.childNode(withName: "htAtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAppleCrateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtjDew(on root: SCNNode) {
        if root.childNode(withName: "htAtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAppleCrateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htAtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAppleCrateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAppleCrateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtjStone(on root: SCNNode) {
        if root.childNode(withName: "htAtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAppleCrateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htAtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleCrateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htAtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleCrateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtjBase(on root: SCNNode) {
        if root.childNode(withName: "htAtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleCrateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htAtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAppleCrateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAppleCrateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
