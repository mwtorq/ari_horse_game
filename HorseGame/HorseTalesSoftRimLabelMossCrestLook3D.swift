import SceneKit
import UIKit

/// Soft HT SoftRimLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHNBlooms(on: root)
        addKHNStems(on: root)
        addKHNLeaves(on: root)
        addKHNBees(on: root)
        addKHNDew(on: root)
        addKHNGrass(on: root)
        addKHNButterfly(on: root)
        addKHNStone(on: root)
        addKHNSoil(on: root)
        addKHNCloth(on: root)
        addKHNBase(on: root)
        addKHNShadow(on: root)
        polishSoftRimLabelMossCrestMaterials(on: root)
    }

    private static func addKHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHNStems(on root: SCNNode) {
        if root.childNode(withName: "htKHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHNBees(on root: SCNNode) {
        if root.childNode(withName: "htKHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHNDew(on root: SCNNode) {
        if root.childNode(withName: "htKHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHNStone(on root: SCNNode) {
        if root.childNode(withName: "htKHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHNBase(on root: SCNNode) {
        if root.childNode(withName: "htKHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
