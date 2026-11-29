import SceneKit
import UIKit

/// Soft HT SoftLamprodermaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLamprodermaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIiwBlooms(on: root)
        addIiwStems(on: root)
        addIiwLeaves(on: root)
        addIiwBees(on: root)
        addIiwDew(on: root)
        addIiwGrass(on: root)
        addIiwButterfly(on: root)
        addIiwStone(on: root)
        addIiwSoil(on: root)
        addIiwCloth(on: root)
        addIiwBase(on: root)
        addIiwShadow(on: root)
        polishSoftLamprodermaCrestMaterials(on: root)
    }

    private static func addIiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLamprodermaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiwStems(on root: SCNNode) {
        if root.childNode(withName: "htIiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLamprodermaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLamprodermaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIiwBees(on root: SCNNode) {
        if root.childNode(withName: "htIiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLamprodermaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiwDew(on root: SCNNode) {
        if root.childNode(withName: "htIiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLamprodermaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLamprodermaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLamprodermaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiwStone(on root: SCNNode) {
        if root.childNode(withName: "htIiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLamprodermaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLamprodermaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLamprodermaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiwBase(on root: SCNNode) {
        if root.childNode(withName: "htIiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLamprodermaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLamprodermaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLamprodermaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
