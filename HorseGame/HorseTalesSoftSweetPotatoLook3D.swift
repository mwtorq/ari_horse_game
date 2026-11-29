import SceneKit
import UIKit

/// Soft HT SoftSweetPotato accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetPotatoLook3D {

    static func applyAll(on root: SCNNode) {
        addSwpBlooms(on: root)
        addSwpStems(on: root)
        addSwpLeaves(on: root)
        addSwpBees(on: root)
        addSwpDew(on: root)
        addSwpGrass(on: root)
        addSwpButterfly(on: root)
        addSwpStone(on: root)
        addSwpSoil(on: root)
        addSwpCloth(on: root)
        addSwpBase(on: root)
        addSwpShadow(on: root)
        polishSoftSweetPotatoMaterials(on: root)
    }

    private static func addSwpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetPotatoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwpStems(on root: SCNNode) {
        if root.childNode(withName: "htSwpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetPotatoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetPotatoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwpBees(on root: SCNNode) {
        if root.childNode(withName: "htSwpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetPotatoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwpDew(on root: SCNNode) {
        if root.childNode(withName: "htSwpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetPotatoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetPotatoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetPotatoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwpStone(on root: SCNNode) {
        if root.childNode(withName: "htSwpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetPotatoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetPotatoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetPotatoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwpBase(on root: SCNNode) {
        if root.childNode(withName: "htSwpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetPotatoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetPotatoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetPotatoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
