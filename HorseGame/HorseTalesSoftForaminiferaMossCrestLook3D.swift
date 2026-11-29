import SceneKit
import UIKit

/// Soft HT SoftForaminiferaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForaminiferaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmjBlooms(on: root)
        addKmjStems(on: root)
        addKmjLeaves(on: root)
        addKmjBees(on: root)
        addKmjDew(on: root)
        addKmjGrass(on: root)
        addKmjButterfly(on: root)
        addKmjStone(on: root)
        addKmjSoil(on: root)
        addKmjCloth(on: root)
        addKmjBase(on: root)
        addKmjShadow(on: root)
        polishSoftForaminiferaMossCrestMaterials(on: root)
    }

    private static func addKmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softForaminiferaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmjStems(on root: SCNNode) {
        if root.childNode(withName: "htKmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softForaminiferaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softForaminiferaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmjBees(on root: SCNNode) {
        if root.childNode(withName: "htKmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softForaminiferaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmjDew(on root: SCNNode) {
        if root.childNode(withName: "htKmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softForaminiferaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softForaminiferaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softForaminiferaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmjStone(on root: SCNNode) {
        if root.childNode(withName: "htKmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softForaminiferaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForaminiferaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForaminiferaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmjBase(on root: SCNNode) {
        if root.childNode(withName: "htKmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForaminiferaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForaminiferaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForaminiferaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
