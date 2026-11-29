import SceneKit
import UIKit

/// Soft HT SoftTubiferaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubiferaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOiwBlooms(on: root)
        addOiwStems(on: root)
        addOiwLeaves(on: root)
        addOiwBees(on: root)
        addOiwDew(on: root)
        addOiwGrass(on: root)
        addOiwButterfly(on: root)
        addOiwStone(on: root)
        addOiwSoil(on: root)
        addOiwCloth(on: root)
        addOiwBase(on: root)
        addOiwShadow(on: root)
        polishSoftTubiferaCrestMaterials(on: root)
    }

    private static func addOiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubiferaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiwStems(on root: SCNNode) {
        if root.childNode(withName: "htOiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubiferaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubiferaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOiwBees(on root: SCNNode) {
        if root.childNode(withName: "htOiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubiferaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiwDew(on root: SCNNode) {
        if root.childNode(withName: "htOiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubiferaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubiferaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubiferaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiwStone(on root: SCNNode) {
        if root.childNode(withName: "htOiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubiferaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubiferaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubiferaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiwBase(on root: SCNNode) {
        if root.childNode(withName: "htOiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubiferaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubiferaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubiferaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
