import SceneKit
import UIKit

/// Soft HT SoftDryerDesiccantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryerDesiccantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMNBlooms(on: root)
        addEMNStems(on: root)
        addEMNLeaves(on: root)
        addEMNBees(on: root)
        addEMNDew(on: root)
        addEMNGrass(on: root)
        addEMNButterfly(on: root)
        addEMNStone(on: root)
        addEMNSoil(on: root)
        addEMNCloth(on: root)
        addEMNBase(on: root)
        addEMNShadow(on: root)
        polishSoftDryerDesiccantMossCrestMaterials(on: root)
    }

    private static func addEMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryerDesiccantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMNStems(on root: SCNNode) {
        if root.childNode(withName: "htEMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryerDesiccantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryerDesiccantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMNBees(on root: SCNNode) {
        if root.childNode(withName: "htEMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryerDesiccantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMNDew(on root: SCNNode) {
        if root.childNode(withName: "htEMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryerDesiccantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryerDesiccantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryerDesiccantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMNStone(on root: SCNNode) {
        if root.childNode(withName: "htEMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryerDesiccantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryerDesiccantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryerDesiccantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMNBase(on root: SCNNode) {
        if root.childNode(withName: "htEMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryerDesiccantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryerDesiccantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryerDesiccantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
