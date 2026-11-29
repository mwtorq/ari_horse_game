import SceneKit
import UIKit

/// Soft HT SoftAntiSeizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntiSeizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSVBlooms(on: root)
        addCSVStems(on: root)
        addCSVLeaves(on: root)
        addCSVBees(on: root)
        addCSVDew(on: root)
        addCSVGrass(on: root)
        addCSVButterfly(on: root)
        addCSVStone(on: root)
        addCSVSoil(on: root)
        addCSVCloth(on: root)
        addCSVBase(on: root)
        addCSVShadow(on: root)
        polishSoftAntiSeizeMossCrestMaterials(on: root)
    }

    private static func addCSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntiSeizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSVStems(on root: SCNNode) {
        if root.childNode(withName: "htCSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntiSeizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntiSeizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSVBees(on root: SCNNode) {
        if root.childNode(withName: "htCSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntiSeizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSVDew(on root: SCNNode) {
        if root.childNode(withName: "htCSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntiSeizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntiSeizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntiSeizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSVStone(on root: SCNNode) {
        if root.childNode(withName: "htCSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntiSeizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSeizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSeizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSVBase(on root: SCNNode) {
        if root.childNode(withName: "htCSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSeizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAntiSeizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntiSeizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
