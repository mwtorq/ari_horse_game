import SceneKit
import UIKit

/// Soft HT SoftWaterPressureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPressureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXNBlooms(on: root)
        addGXNStems(on: root)
        addGXNLeaves(on: root)
        addGXNBees(on: root)
        addGXNDew(on: root)
        addGXNGrass(on: root)
        addGXNButterfly(on: root)
        addGXNStone(on: root)
        addGXNSoil(on: root)
        addGXNCloth(on: root)
        addGXNBase(on: root)
        addGXNShadow(on: root)
        polishSoftWaterPressureMossCrestMaterials(on: root)
    }

    private static func addGXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPressureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXNStems(on root: SCNNode) {
        if root.childNode(withName: "htGXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPressureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPressureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXNBees(on root: SCNNode) {
        if root.childNode(withName: "htGXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPressureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXNDew(on root: SCNNode) {
        if root.childNode(withName: "htGXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPressureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPressureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPressureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXNStone(on root: SCNNode) {
        if root.childNode(withName: "htGXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPressureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterPressureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterPressureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXNBase(on root: SCNNode) {
        if root.childNode(withName: "htGXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterPressureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterPressureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPressureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
