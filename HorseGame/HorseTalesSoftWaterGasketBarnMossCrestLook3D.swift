import SceneKit
import UIKit

/// Soft HT SoftWaterGasketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterGasketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXHBlooms(on: root)
        addGXHStems(on: root)
        addGXHLeaves(on: root)
        addGXHBees(on: root)
        addGXHDew(on: root)
        addGXHGrass(on: root)
        addGXHButterfly(on: root)
        addGXHStone(on: root)
        addGXHSoil(on: root)
        addGXHCloth(on: root)
        addGXHBase(on: root)
        addGXHShadow(on: root)
        polishSoftWaterGasketBarnMossCrestMaterials(on: root)
    }

    private static func addGXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterGasketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXHStems(on root: SCNNode) {
        if root.childNode(withName: "htGXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterGasketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterGasketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXHBees(on root: SCNNode) {
        if root.childNode(withName: "htGXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterGasketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXHDew(on root: SCNNode) {
        if root.childNode(withName: "htGXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterGasketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterGasketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterGasketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXHStone(on root: SCNNode) {
        if root.childNode(withName: "htGXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterGasketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterGasketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterGasketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXHBase(on root: SCNNode) {
        if root.childNode(withName: "htGXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterGasketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterGasketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterGasketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
