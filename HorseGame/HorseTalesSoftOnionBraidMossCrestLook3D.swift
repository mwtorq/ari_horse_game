import SceneKit
import UIKit

/// Soft HT SoftOnionBraidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOnionBraidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLtjBlooms(on: root)
        addLtjStems(on: root)
        addLtjLeaves(on: root)
        addLtjBees(on: root)
        addLtjDew(on: root)
        addLtjGrass(on: root)
        addLtjButterfly(on: root)
        addLtjStone(on: root)
        addLtjSoil(on: root)
        addLtjCloth(on: root)
        addLtjBase(on: root)
        addLtjShadow(on: root)
        polishSoftOnionBraidMossCrestMaterials(on: root)
    }

    private static func addLtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOnionBraidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtjStems(on root: SCNNode) {
        if root.childNode(withName: "htLtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOnionBraidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOnionBraidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtjBees(on root: SCNNode) {
        if root.childNode(withName: "htLtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOnionBraidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtjDew(on root: SCNNode) {
        if root.childNode(withName: "htLtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOnionBraidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOnionBraidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOnionBraidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtjStone(on root: SCNNode) {
        if root.childNode(withName: "htLtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOnionBraidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOnionBraidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOnionBraidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtjBase(on root: SCNNode) {
        if root.childNode(withName: "htLtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOnionBraidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOnionBraidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOnionBraidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
