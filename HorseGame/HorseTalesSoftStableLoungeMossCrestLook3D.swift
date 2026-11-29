import SceneKit
import UIKit

/// Soft HT SoftStableLoungeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableLoungeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRNBlooms(on: root)
        addGRNStems(on: root)
        addGRNLeaves(on: root)
        addGRNBees(on: root)
        addGRNDew(on: root)
        addGRNGrass(on: root)
        addGRNButterfly(on: root)
        addGRNStone(on: root)
        addGRNSoil(on: root)
        addGRNCloth(on: root)
        addGRNBase(on: root)
        addGRNShadow(on: root)
        polishSoftStableLoungeMossCrestMaterials(on: root)
    }

    private static func addGRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableLoungeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRNStems(on root: SCNNode) {
        if root.childNode(withName: "htGRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableLoungeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableLoungeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRNBees(on root: SCNNode) {
        if root.childNode(withName: "htGRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableLoungeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRNDew(on root: SCNNode) {
        if root.childNode(withName: "htGRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableLoungeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableLoungeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableLoungeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRNStone(on root: SCNNode) {
        if root.childNode(withName: "htGRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableLoungeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoungeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoungeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRNBase(on root: SCNNode) {
        if root.childNode(withName: "htGRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoungeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoungeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableLoungeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
