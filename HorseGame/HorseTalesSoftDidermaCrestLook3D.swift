import SceneKit
import UIKit

/// Soft HT SoftDidermaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDidermaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMiwBlooms(on: root)
        addMiwStems(on: root)
        addMiwLeaves(on: root)
        addMiwBees(on: root)
        addMiwDew(on: root)
        addMiwGrass(on: root)
        addMiwButterfly(on: root)
        addMiwStone(on: root)
        addMiwSoil(on: root)
        addMiwCloth(on: root)
        addMiwBase(on: root)
        addMiwShadow(on: root)
        polishSoftDidermaCrestMaterials(on: root)
    }

    private static func addMiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDidermaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiwStems(on root: SCNNode) {
        if root.childNode(withName: "htMiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDidermaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDidermaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMiwBees(on root: SCNNode) {
        if root.childNode(withName: "htMiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDidermaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiwDew(on root: SCNNode) {
        if root.childNode(withName: "htMiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDidermaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDidermaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDidermaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiwStone(on root: SCNNode) {
        if root.childNode(withName: "htMiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDidermaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDidermaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDidermaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiwBase(on root: SCNNode) {
        if root.childNode(withName: "htMiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDidermaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDidermaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDidermaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
