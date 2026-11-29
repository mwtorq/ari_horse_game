import SceneKit
import UIKit

/// Soft HT SoftSpotCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpotCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFUBlooms(on: root)
        addBFUStems(on: root)
        addBFULeaves(on: root)
        addBFUBees(on: root)
        addBFUDew(on: root)
        addBFUGrass(on: root)
        addBFUButterfly(on: root)
        addBFUStone(on: root)
        addBFUSoil(on: root)
        addBFUCloth(on: root)
        addBFUBase(on: root)
        addBFUShadow(on: root)
        polishSoftSpotCleanerMossCrestMaterials(on: root)
    }

    private static func addBFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpotCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFUStems(on root: SCNNode) {
        if root.childNode(withName: "htBFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpotCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpotCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFUBees(on root: SCNNode) {
        if root.childNode(withName: "htBFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpotCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFUDew(on root: SCNNode) {
        if root.childNode(withName: "htBFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpotCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpotCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpotCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFUStone(on root: SCNNode) {
        if root.childNode(withName: "htBFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpotCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpotCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpotCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFUBase(on root: SCNNode) {
        if root.childNode(withName: "htBFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpotCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpotCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpotCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
