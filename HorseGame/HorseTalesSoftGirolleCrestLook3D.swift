import SceneKit
import UIKit

/// Soft HT SoftGirolleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirolleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCccBlooms(on: root)
        addCccStems(on: root)
        addCccLeaves(on: root)
        addCccBees(on: root)
        addCccDew(on: root)
        addCccGrass(on: root)
        addCccButterfly(on: root)
        addCccStone(on: root)
        addCccSoil(on: root)
        addCccCloth(on: root)
        addCccBase(on: root)
        addCccShadow(on: root)
        polishSoftGirolleCrestMaterials(on: root)
    }

    private static func addCccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirolleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCccStems(on root: SCNNode) {
        if root.childNode(withName: "htCccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirolleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirolleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCccBees(on root: SCNNode) {
        if root.childNode(withName: "htCccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirolleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCccDew(on root: SCNNode) {
        if root.childNode(withName: "htCccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirolleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCccGrass(on root: SCNNode) {
        if root.childNode(withName: "htCccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirolleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirolleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCccStone(on root: SCNNode) {
        if root.childNode(withName: "htCccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirolleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCccSoil(on root: SCNNode) {
        if root.childNode(withName: "htCccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirolleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCccCloth(on root: SCNNode) {
        if root.childNode(withName: "htCccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirolleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCccBase(on root: SCNNode) {
        if root.childNode(withName: "htCccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirolleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCccShadow(on root: SCNNode) {
        if root.childNode(withName: "htCccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCccShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirolleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirolleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
