import SceneKit
import UIKit

/// Soft HT SoftComatrichaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComatrichaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHiwBlooms(on: root)
        addHiwStems(on: root)
        addHiwLeaves(on: root)
        addHiwBees(on: root)
        addHiwDew(on: root)
        addHiwGrass(on: root)
        addHiwButterfly(on: root)
        addHiwStone(on: root)
        addHiwSoil(on: root)
        addHiwCloth(on: root)
        addHiwBase(on: root)
        addHiwShadow(on: root)
        polishSoftComatrichaCrestMaterials(on: root)
    }

    private static func addHiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softComatrichaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiwStems(on root: SCNNode) {
        if root.childNode(withName: "htHiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softComatrichaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softComatrichaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHiwBees(on root: SCNNode) {
        if root.childNode(withName: "htHiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softComatrichaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiwDew(on root: SCNNode) {
        if root.childNode(withName: "htHiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softComatrichaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softComatrichaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softComatrichaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiwStone(on root: SCNNode) {
        if root.childNode(withName: "htHiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softComatrichaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softComatrichaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softComatrichaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiwBase(on root: SCNNode) {
        if root.childNode(withName: "htHiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softComatrichaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softComatrichaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComatrichaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
