import SceneKit
import UIKit

/// Soft HT SoftCeratiomyxaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCeratiomyxaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAiwBlooms(on: root)
        addAiwStems(on: root)
        addAiwLeaves(on: root)
        addAiwBees(on: root)
        addAiwDew(on: root)
        addAiwGrass(on: root)
        addAiwButterfly(on: root)
        addAiwStone(on: root)
        addAiwSoil(on: root)
        addAiwCloth(on: root)
        addAiwBase(on: root)
        addAiwShadow(on: root)
        polishSoftCeratiomyxaCrestMaterials(on: root)
    }

    private static func addAiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCeratiomyxaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiwStems(on root: SCNNode) {
        if root.childNode(withName: "htAiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCeratiomyxaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCeratiomyxaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAiwBees(on root: SCNNode) {
        if root.childNode(withName: "htAiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCeratiomyxaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiwDew(on root: SCNNode) {
        if root.childNode(withName: "htAiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCeratiomyxaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCeratiomyxaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCeratiomyxaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiwStone(on root: SCNNode) {
        if root.childNode(withName: "htAiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCeratiomyxaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeratiomyxaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeratiomyxaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiwBase(on root: SCNNode) {
        if root.childNode(withName: "htAiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeratiomyxaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeratiomyxaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCeratiomyxaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
