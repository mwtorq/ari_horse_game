import SceneKit
import UIKit

/// Soft HT SoftBodyProtectorRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyProtectorRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNNBlooms(on: root)
        addGNNStems(on: root)
        addGNNLeaves(on: root)
        addGNNBees(on: root)
        addGNNDew(on: root)
        addGNNGrass(on: root)
        addGNNButterfly(on: root)
        addGNNStone(on: root)
        addGNNSoil(on: root)
        addGNNCloth(on: root)
        addGNNBase(on: root)
        addGNNShadow(on: root)
        polishSoftBodyProtectorRaceMossCrestMaterials(on: root)
    }

    private static func addGNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyProtectorRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNNStems(on root: SCNNode) {
        if root.childNode(withName: "htGNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyProtectorRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyProtectorRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNNBees(on root: SCNNode) {
        if root.childNode(withName: "htGNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyProtectorRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNNDew(on root: SCNNode) {
        if root.childNode(withName: "htGNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyProtectorRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyProtectorRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyProtectorRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNNStone(on root: SCNNode) {
        if root.childNode(withName: "htGNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyProtectorRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyProtectorRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyProtectorRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNNBase(on root: SCNNode) {
        if root.childNode(withName: "htGNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyProtectorRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyProtectorRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyProtectorRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
