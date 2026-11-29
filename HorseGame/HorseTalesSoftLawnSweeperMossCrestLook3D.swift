import SceneKit
import UIKit

/// Soft HT SoftLawnSweeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLawnSweeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOWBlooms(on: root)
        addDOWStems(on: root)
        addDOWLeaves(on: root)
        addDOWBees(on: root)
        addDOWDew(on: root)
        addDOWGrass(on: root)
        addDOWButterfly(on: root)
        addDOWStone(on: root)
        addDOWSoil(on: root)
        addDOWCloth(on: root)
        addDOWBase(on: root)
        addDOWShadow(on: root)
        polishSoftLawnSweeperMossCrestMaterials(on: root)
    }

    private static func addDOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLawnSweeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOWStems(on root: SCNNode) {
        if root.childNode(withName: "htDOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLawnSweeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLawnSweeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOWBees(on root: SCNNode) {
        if root.childNode(withName: "htDOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLawnSweeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOWDew(on root: SCNNode) {
        if root.childNode(withName: "htDOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLawnSweeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLawnSweeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLawnSweeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOWStone(on root: SCNNode) {
        if root.childNode(withName: "htDOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLawnSweeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLawnSweeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLawnSweeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOWBase(on root: SCNNode) {
        if root.childNode(withName: "htDOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLawnSweeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLawnSweeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLawnSweeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
