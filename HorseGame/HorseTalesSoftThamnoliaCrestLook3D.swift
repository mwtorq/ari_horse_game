import SceneKit
import UIKit

/// Soft HT SoftThamnoliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThamnoliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRajBlooms(on: root)
        addRajStems(on: root)
        addRajLeaves(on: root)
        addRajBees(on: root)
        addRajDew(on: root)
        addRajGrass(on: root)
        addRajButterfly(on: root)
        addRajStone(on: root)
        addRajSoil(on: root)
        addRajCloth(on: root)
        addRajBase(on: root)
        addRajShadow(on: root)
        polishSoftThamnoliaCrestMaterials(on: root)
    }

    private static func addRajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThamnoliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRajStems(on root: SCNNode) {
        if root.childNode(withName: "htRajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThamnoliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThamnoliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRajBees(on root: SCNNode) {
        if root.childNode(withName: "htRajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThamnoliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRajDew(on root: SCNNode) {
        if root.childNode(withName: "htRajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThamnoliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRajGrass(on root: SCNNode) {
        if root.childNode(withName: "htRajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThamnoliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThamnoliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRajStone(on root: SCNNode) {
        if root.childNode(withName: "htRajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThamnoliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRajSoil(on root: SCNNode) {
        if root.childNode(withName: "htRajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThamnoliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRajCloth(on root: SCNNode) {
        if root.childNode(withName: "htRajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThamnoliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRajBase(on root: SCNNode) {
        if root.childNode(withName: "htRajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThamnoliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRajShadow(on root: SCNNode) {
        if root.childNode(withName: "htRajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRajShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThamnoliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThamnoliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
