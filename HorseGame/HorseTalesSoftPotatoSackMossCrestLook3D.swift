import SceneKit
import UIKit

/// Soft HT SoftPotatoSackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotatoSackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKtjBlooms(on: root)
        addKtjStems(on: root)
        addKtjLeaves(on: root)
        addKtjBees(on: root)
        addKtjDew(on: root)
        addKtjGrass(on: root)
        addKtjButterfly(on: root)
        addKtjStone(on: root)
        addKtjSoil(on: root)
        addKtjCloth(on: root)
        addKtjBase(on: root)
        addKtjShadow(on: root)
        polishSoftPotatoSackMossCrestMaterials(on: root)
    }

    private static func addKtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotatoSackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtjStems(on root: SCNNode) {
        if root.childNode(withName: "htKtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotatoSackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotatoSackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKtjBees(on root: SCNNode) {
        if root.childNode(withName: "htKtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotatoSackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtjDew(on root: SCNNode) {
        if root.childNode(withName: "htKtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotatoSackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htKtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotatoSackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotatoSackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtjStone(on root: SCNNode) {
        if root.childNode(withName: "htKtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotatoSackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htKtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoSackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htKtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoSackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtjBase(on root: SCNNode) {
        if root.childNode(withName: "htKtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoSackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htKtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoSackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotatoSackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
