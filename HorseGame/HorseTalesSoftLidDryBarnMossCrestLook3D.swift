import SceneKit
import UIKit

/// Soft HT SoftLidDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKANBlooms(on: root)
        addKANStems(on: root)
        addKANLeaves(on: root)
        addKANBees(on: root)
        addKANDew(on: root)
        addKANGrass(on: root)
        addKANButterfly(on: root)
        addKANStone(on: root)
        addKANSoil(on: root)
        addKANCloth(on: root)
        addKANBase(on: root)
        addKANShadow(on: root)
        polishSoftLidDryBarnMossCrestMaterials(on: root)
    }

    private static func addKANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKANStems(on root: SCNNode) {
        if root.childNode(withName: "htKANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKANBees(on root: SCNNode) {
        if root.childNode(withName: "htKANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKANDew(on root: SCNNode) {
        if root.childNode(withName: "htKANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKANGrass(on root: SCNNode) {
        if root.childNode(withName: "htKANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKANStone(on root: SCNNode) {
        if root.childNode(withName: "htKANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKANSoil(on root: SCNNode) {
        if root.childNode(withName: "htKANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKANCloth(on root: SCNNode) {
        if root.childNode(withName: "htKANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKANBase(on root: SCNNode) {
        if root.childNode(withName: "htKANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKANShadow(on root: SCNNode) {
        if root.childNode(withName: "htKANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKANShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
