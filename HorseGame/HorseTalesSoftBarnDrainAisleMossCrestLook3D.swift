import SceneKit
import UIKit

/// Soft HT SoftBarnDrainAisleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnDrainAisleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOUBlooms(on: root)
        addGOUStems(on: root)
        addGOULeaves(on: root)
        addGOUBees(on: root)
        addGOUDew(on: root)
        addGOUGrass(on: root)
        addGOUButterfly(on: root)
        addGOUStone(on: root)
        addGOUSoil(on: root)
        addGOUCloth(on: root)
        addGOUBase(on: root)
        addGOUShadow(on: root)
        polishSoftBarnDrainAisleMossCrestMaterials(on: root)
    }

    private static func addGOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnDrainAisleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOUStems(on root: SCNNode) {
        if root.childNode(withName: "htGOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnDrainAisleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnDrainAisleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOUBees(on root: SCNNode) {
        if root.childNode(withName: "htGOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnDrainAisleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOUDew(on root: SCNNode) {
        if root.childNode(withName: "htGOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnDrainAisleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnDrainAisleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnDrainAisleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOUStone(on root: SCNNode) {
        if root.childNode(withName: "htGOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnDrainAisleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnDrainAisleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnDrainAisleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOUBase(on root: SCNNode) {
        if root.childNode(withName: "htGOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnDrainAisleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnDrainAisleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnDrainAisleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
