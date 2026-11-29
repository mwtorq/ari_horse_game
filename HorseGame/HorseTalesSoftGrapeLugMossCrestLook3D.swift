import SceneKit
import UIKit

/// Soft HT SoftGrapeLugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrapeLugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGtjBlooms(on: root)
        addGtjStems(on: root)
        addGtjLeaves(on: root)
        addGtjBees(on: root)
        addGtjDew(on: root)
        addGtjGrass(on: root)
        addGtjButterfly(on: root)
        addGtjStone(on: root)
        addGtjSoil(on: root)
        addGtjCloth(on: root)
        addGtjBase(on: root)
        addGtjShadow(on: root)
        polishSoftGrapeLugMossCrestMaterials(on: root)
    }

    private static func addGtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrapeLugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtjStems(on root: SCNNode) {
        if root.childNode(withName: "htGtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrapeLugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrapeLugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGtjBees(on root: SCNNode) {
        if root.childNode(withName: "htGtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrapeLugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtjDew(on root: SCNNode) {
        if root.childNode(withName: "htGtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrapeLugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htGtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrapeLugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrapeLugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtjStone(on root: SCNNode) {
        if root.childNode(withName: "htGtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrapeLugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htGtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrapeLugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htGtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrapeLugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtjBase(on root: SCNNode) {
        if root.childNode(withName: "htGtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrapeLugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htGtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrapeLugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrapeLugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
