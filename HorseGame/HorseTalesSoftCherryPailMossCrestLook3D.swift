import SceneKit
import UIKit

/// Soft HT SoftCherryPailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherryPailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEtjBlooms(on: root)
        addEtjStems(on: root)
        addEtjLeaves(on: root)
        addEtjBees(on: root)
        addEtjDew(on: root)
        addEtjGrass(on: root)
        addEtjButterfly(on: root)
        addEtjStone(on: root)
        addEtjSoil(on: root)
        addEtjCloth(on: root)
        addEtjBase(on: root)
        addEtjShadow(on: root)
        polishSoftCherryPailMossCrestMaterials(on: root)
    }

    private static func addEtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherryPailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtjStems(on root: SCNNode) {
        if root.childNode(withName: "htEtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherryPailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherryPailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEtjBees(on root: SCNNode) {
        if root.childNode(withName: "htEtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherryPailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtjDew(on root: SCNNode) {
        if root.childNode(withName: "htEtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherryPailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htEtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherryPailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherryPailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtjStone(on root: SCNNode) {
        if root.childNode(withName: "htEtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherryPailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htEtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCherryPailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htEtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCherryPailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtjBase(on root: SCNNode) {
        if root.childNode(withName: "htEtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCherryPailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htEtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCherryPailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherryPailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
