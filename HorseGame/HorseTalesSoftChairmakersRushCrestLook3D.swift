import SceneKit
import UIKit

/// Soft HT SoftChairmakersRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChairmakersRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMggBlooms(on: root)
        addMggStems(on: root)
        addMggLeaves(on: root)
        addMggBees(on: root)
        addMggDew(on: root)
        addMggGrass(on: root)
        addMggButterfly(on: root)
        addMggStone(on: root)
        addMggSoil(on: root)
        addMggCloth(on: root)
        addMggBase(on: root)
        addMggShadow(on: root)
        polishSoftChairmakersRushCrestMaterials(on: root)
    }

    private static func addMggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChairmakersRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMggStems(on root: SCNNode) {
        if root.childNode(withName: "htMggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChairmakersRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChairmakersRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMggBees(on root: SCNNode) {
        if root.childNode(withName: "htMggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChairmakersRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMggDew(on root: SCNNode) {
        if root.childNode(withName: "htMggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChairmakersRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMggGrass(on root: SCNNode) {
        if root.childNode(withName: "htMggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChairmakersRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChairmakersRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMggStone(on root: SCNNode) {
        if root.childNode(withName: "htMggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChairmakersRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMggSoil(on root: SCNNode) {
        if root.childNode(withName: "htMggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChairmakersRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMggCloth(on root: SCNNode) {
        if root.childNode(withName: "htMggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChairmakersRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMggBase(on root: SCNNode) {
        if root.childNode(withName: "htMggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChairmakersRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMggShadow(on root: SCNNode) {
        if root.childNode(withName: "htMggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMggShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChairmakersRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChairmakersRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
