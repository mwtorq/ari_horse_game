import SceneKit
import UIKit

/// Soft HT SoftScissorTraumaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScissorTraumaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDNBlooms(on: root)
        addGDNStems(on: root)
        addGDNLeaves(on: root)
        addGDNBees(on: root)
        addGDNDew(on: root)
        addGDNGrass(on: root)
        addGDNButterfly(on: root)
        addGDNStone(on: root)
        addGDNSoil(on: root)
        addGDNCloth(on: root)
        addGDNBase(on: root)
        addGDNShadow(on: root)
        polishSoftScissorTraumaMossCrestMaterials(on: root)
    }

    private static func addGDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScissorTraumaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDNStems(on root: SCNNode) {
        if root.childNode(withName: "htGDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScissorTraumaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScissorTraumaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDNBees(on root: SCNNode) {
        if root.childNode(withName: "htGDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScissorTraumaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDNDew(on root: SCNNode) {
        if root.childNode(withName: "htGDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScissorTraumaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScissorTraumaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScissorTraumaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDNStone(on root: SCNNode) {
        if root.childNode(withName: "htGDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScissorTraumaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScissorTraumaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScissorTraumaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDNBase(on root: SCNNode) {
        if root.childNode(withName: "htGDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScissorTraumaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScissorTraumaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScissorTraumaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
