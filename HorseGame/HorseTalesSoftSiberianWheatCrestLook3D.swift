import SceneKit
import UIKit

/// Soft HT SoftSiberianWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiberianWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSiwBlooms(on: root)
        addSiwStems(on: root)
        addSiwLeaves(on: root)
        addSiwBees(on: root)
        addSiwDew(on: root)
        addSiwGrass(on: root)
        addSiwButterfly(on: root)
        addSiwStone(on: root)
        addSiwSoil(on: root)
        addSiwCloth(on: root)
        addSiwBase(on: root)
        addSiwShadow(on: root)
        polishSoftSiberianWheatCrestMaterials(on: root)
    }

    private static func addSiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiberianWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiwStems(on root: SCNNode) {
        if root.childNode(withName: "htSiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiberianWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiberianWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSiwBees(on root: SCNNode) {
        if root.childNode(withName: "htSiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiberianWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiwDew(on root: SCNNode) {
        if root.childNode(withName: "htSiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiberianWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiberianWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiberianWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiwStone(on root: SCNNode) {
        if root.childNode(withName: "htSiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiberianWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiberianWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiberianWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiwBase(on root: SCNNode) {
        if root.childNode(withName: "htSiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiberianWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiberianWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiberianWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
