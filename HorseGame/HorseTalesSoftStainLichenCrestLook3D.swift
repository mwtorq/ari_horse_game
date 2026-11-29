import SceneKit
import UIKit

/// Soft HT SoftStainLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStainLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStjBlooms(on: root)
        addStjStems(on: root)
        addStjLeaves(on: root)
        addStjBees(on: root)
        addStjDew(on: root)
        addStjGrass(on: root)
        addStjButterfly(on: root)
        addStjStone(on: root)
        addStjSoil(on: root)
        addStjCloth(on: root)
        addStjBase(on: root)
        addStjShadow(on: root)
        polishSoftStainLichenCrestMaterials(on: root)
    }

    private static func addStjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStainLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStjStems(on root: SCNNode) {
        if root.childNode(withName: "htStjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStainLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStainLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStjBees(on root: SCNNode) {
        if root.childNode(withName: "htStjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStainLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStjDew(on root: SCNNode) {
        if root.childNode(withName: "htStjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStainLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStjGrass(on root: SCNNode) {
        if root.childNode(withName: "htStjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStainLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStainLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStjStone(on root: SCNNode) {
        if root.childNode(withName: "htStjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStainLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStjSoil(on root: SCNNode) {
        if root.childNode(withName: "htStjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStainLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStjCloth(on root: SCNNode) {
        if root.childNode(withName: "htStjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStainLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStjBase(on root: SCNNode) {
        if root.childNode(withName: "htStjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStainLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStjShadow(on root: SCNNode) {
        if root.childNode(withName: "htStjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStainLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStainLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
