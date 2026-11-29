import SceneKit
import UIKit

/// Soft HT SoftFrostRimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostRimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVpjBlooms(on: root)
        addVpjStems(on: root)
        addVpjLeaves(on: root)
        addVpjBees(on: root)
        addVpjDew(on: root)
        addVpjGrass(on: root)
        addVpjButterfly(on: root)
        addVpjStone(on: root)
        addVpjSoil(on: root)
        addVpjCloth(on: root)
        addVpjBase(on: root)
        addVpjShadow(on: root)
        polishSoftFrostRimMossCrestMaterials(on: root)
    }

    private static func addVpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostRimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpjStems(on root: SCNNode) {
        if root.childNode(withName: "htVpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostRimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostRimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVpjBees(on root: SCNNode) {
        if root.childNode(withName: "htVpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostRimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpjDew(on root: SCNNode) {
        if root.childNode(withName: "htVpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostRimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htVpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostRimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostRimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpjStone(on root: SCNNode) {
        if root.childNode(withName: "htVpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostRimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htVpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostRimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htVpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostRimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpjBase(on root: SCNNode) {
        if root.childNode(withName: "htVpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostRimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htVpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostRimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostRimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
