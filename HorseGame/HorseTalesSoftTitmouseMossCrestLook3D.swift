import SceneKit
import UIKit

/// Soft HT SoftTitmouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTitmouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwrBlooms(on: root)
        addSwrStems(on: root)
        addSwrLeaves(on: root)
        addSwrBees(on: root)
        addSwrDew(on: root)
        addSwrGrass(on: root)
        addSwrButterfly(on: root)
        addSwrStone(on: root)
        addSwrSoil(on: root)
        addSwrCloth(on: root)
        addSwrBase(on: root)
        addSwrShadow(on: root)
        polishSoftTitmouseMossCrestMaterials(on: root)
    }

    private static func addSwrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTitmouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwrStems(on root: SCNNode) {
        if root.childNode(withName: "htSwrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTitmouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTitmouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwrBees(on root: SCNNode) {
        if root.childNode(withName: "htSwrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTitmouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwrDew(on root: SCNNode) {
        if root.childNode(withName: "htSwrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTitmouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTitmouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTitmouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwrStone(on root: SCNNode) {
        if root.childNode(withName: "htSwrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTitmouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwrBase(on root: SCNNode) {
        if root.childNode(withName: "htSwrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTitmouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
