import SceneKit
import UIKit

/// Soft HT SoftOlneyThreesquareCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOlneyThreesquareCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLggBlooms(on: root)
        addLggStems(on: root)
        addLggLeaves(on: root)
        addLggBees(on: root)
        addLggDew(on: root)
        addLggGrass(on: root)
        addLggButterfly(on: root)
        addLggStone(on: root)
        addLggSoil(on: root)
        addLggCloth(on: root)
        addLggBase(on: root)
        addLggShadow(on: root)
        polishSoftOlneyThreesquareCrestMaterials(on: root)
    }

    private static func addLggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOlneyThreesquareCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLggStems(on root: SCNNode) {
        if root.childNode(withName: "htLggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOlneyThreesquareCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOlneyThreesquareCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLggBees(on root: SCNNode) {
        if root.childNode(withName: "htLggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOlneyThreesquareCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLggDew(on root: SCNNode) {
        if root.childNode(withName: "htLggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOlneyThreesquareCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLggGrass(on root: SCNNode) {
        if root.childNode(withName: "htLggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOlneyThreesquareCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOlneyThreesquareCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLggStone(on root: SCNNode) {
        if root.childNode(withName: "htLggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOlneyThreesquareCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLggSoil(on root: SCNNode) {
        if root.childNode(withName: "htLggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOlneyThreesquareCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLggCloth(on root: SCNNode) {
        if root.childNode(withName: "htLggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOlneyThreesquareCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLggBase(on root: SCNNode) {
        if root.childNode(withName: "htLggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOlneyThreesquareCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLggShadow(on root: SCNNode) {
        if root.childNode(withName: "htLggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLggShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOlneyThreesquareCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOlneyThreesquareCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
