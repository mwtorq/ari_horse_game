import SceneKit
import UIKit

/// Soft HT SoftHalfPadRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfPadRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMUBlooms(on: root)
        addGMUStems(on: root)
        addGMULeaves(on: root)
        addGMUBees(on: root)
        addGMUDew(on: root)
        addGMUGrass(on: root)
        addGMUButterfly(on: root)
        addGMUStone(on: root)
        addGMUSoil(on: root)
        addGMUCloth(on: root)
        addGMUBase(on: root)
        addGMUShadow(on: root)
        polishSoftHalfPadRaceMossCrestMaterials(on: root)
    }

    private static func addGMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfPadRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMUStems(on root: SCNNode) {
        if root.childNode(withName: "htGMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfPadRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfPadRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMUBees(on root: SCNNode) {
        if root.childNode(withName: "htGMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfPadRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMUDew(on root: SCNNode) {
        if root.childNode(withName: "htGMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfPadRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfPadRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfPadRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMUStone(on root: SCNNode) {
        if root.childNode(withName: "htGMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfPadRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMUBase(on root: SCNNode) {
        if root.childNode(withName: "htGMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfPadRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
