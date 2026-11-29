import SceneKit
import UIKit

/// Soft HT SoftJuniper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJuniperLook3D {

    static func applyAll(on root: SCNNode) {
        addSjnBlooms(on: root)
        addSjnStems(on: root)
        addSjnLeaves(on: root)
        addSjnBees(on: root)
        addSjnDew(on: root)
        addSjnGrass(on: root)
        addSjnButterfly(on: root)
        addSjnStone(on: root)
        addSjnSoil(on: root)
        addSjnCloth(on: root)
        addSjnBase(on: root)
        addSjnShadow(on: root)
        polishSoftJuniperMaterials(on: root)
    }

    private static func addSjnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSjnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJuniperBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjnStems(on root: SCNNode) {
        if root.childNode(withName: "htSjnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJuniperStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSjnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSjnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJuniperLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSjnBees(on root: SCNNode) {
        if root.childNode(withName: "htSjnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJuniperBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjnDew(on root: SCNNode) {
        if root.childNode(withName: "htSjnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJuniperDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSjnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSjnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJuniperGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSjnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSjnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJuniperButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjnStone(on root: SCNNode) {
        if root.childNode(withName: "htSjnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJuniperStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSjnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSjnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJuniperSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSjnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJuniperCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjnBase(on root: SCNNode) {
        if root.childNode(withName: "htSjnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJuniperBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSjnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjnShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJuniperShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJuniperMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
