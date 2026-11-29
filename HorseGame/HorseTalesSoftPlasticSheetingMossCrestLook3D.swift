import SceneKit
import UIKit

/// Soft HT SoftPlasticSheetingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasticSheetingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHHBlooms(on: root)
        addDHHStems(on: root)
        addDHHLeaves(on: root)
        addDHHBees(on: root)
        addDHHDew(on: root)
        addDHHGrass(on: root)
        addDHHButterfly(on: root)
        addDHHStone(on: root)
        addDHHSoil(on: root)
        addDHHCloth(on: root)
        addDHHBase(on: root)
        addDHHShadow(on: root)
        polishSoftPlasticSheetingMossCrestMaterials(on: root)
    }

    private static func addDHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasticSheetingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHHStems(on root: SCNNode) {
        if root.childNode(withName: "htDHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasticSheetingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasticSheetingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHHBees(on root: SCNNode) {
        if root.childNode(withName: "htDHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasticSheetingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHHDew(on root: SCNNode) {
        if root.childNode(withName: "htDHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasticSheetingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasticSheetingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasticSheetingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHHStone(on root: SCNNode) {
        if root.childNode(withName: "htDHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasticSheetingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlasticSheetingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlasticSheetingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHHBase(on root: SCNNode) {
        if root.childNode(withName: "htDHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlasticSheetingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlasticSheetingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasticSheetingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
