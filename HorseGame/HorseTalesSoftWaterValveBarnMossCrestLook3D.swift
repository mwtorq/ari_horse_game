import SceneKit
import UIKit

/// Soft HT SoftWaterValveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterValveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWNBlooms(on: root)
        addGWNStems(on: root)
        addGWNLeaves(on: root)
        addGWNBees(on: root)
        addGWNDew(on: root)
        addGWNGrass(on: root)
        addGWNButterfly(on: root)
        addGWNStone(on: root)
        addGWNSoil(on: root)
        addGWNCloth(on: root)
        addGWNBase(on: root)
        addGWNShadow(on: root)
        polishSoftWaterValveBarnMossCrestMaterials(on: root)
    }

    private static func addGWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterValveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWNStems(on root: SCNNode) {
        if root.childNode(withName: "htGWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterValveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterValveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWNBees(on root: SCNNode) {
        if root.childNode(withName: "htGWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterValveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWNDew(on root: SCNNode) {
        if root.childNode(withName: "htGWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterValveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterValveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterValveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWNStone(on root: SCNNode) {
        if root.childNode(withName: "htGWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterValveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterValveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterValveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWNBase(on root: SCNNode) {
        if root.childNode(withName: "htGWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterValveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterValveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterValveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
