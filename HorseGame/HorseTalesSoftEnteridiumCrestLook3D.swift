import SceneKit
import UIKit

/// Soft HT SoftEnteridiumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnteridiumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPiwBlooms(on: root)
        addPiwStems(on: root)
        addPiwLeaves(on: root)
        addPiwBees(on: root)
        addPiwDew(on: root)
        addPiwGrass(on: root)
        addPiwButterfly(on: root)
        addPiwStone(on: root)
        addPiwSoil(on: root)
        addPiwCloth(on: root)
        addPiwBase(on: root)
        addPiwShadow(on: root)
        polishSoftEnteridiumCrestMaterials(on: root)
    }

    private static func addPiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnteridiumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiwStems(on root: SCNNode) {
        if root.childNode(withName: "htPiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnteridiumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnteridiumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPiwBees(on root: SCNNode) {
        if root.childNode(withName: "htPiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnteridiumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiwDew(on root: SCNNode) {
        if root.childNode(withName: "htPiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnteridiumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnteridiumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnteridiumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiwStone(on root: SCNNode) {
        if root.childNode(withName: "htPiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnteridiumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnteridiumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnteridiumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiwBase(on root: SCNNode) {
        if root.childNode(withName: "htPiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnteridiumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnteridiumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnteridiumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
