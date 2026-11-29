import SceneKit
import UIKit

/// Soft HT SoftStableHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRGBlooms(on: root)
        addGRGStems(on: root)
        addGRGLeaves(on: root)
        addGRGBees(on: root)
        addGRGDew(on: root)
        addGRGGrass(on: root)
        addGRGButterfly(on: root)
        addGRGStone(on: root)
        addGRGSoil(on: root)
        addGRGCloth(on: root)
        addGRGBase(on: root)
        addGRGShadow(on: root)
        polishSoftStableHoseMossCrestMaterials(on: root)
    }

    private static func addGRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRGStems(on root: SCNNode) {
        if root.childNode(withName: "htGRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRGBees(on root: SCNNode) {
        if root.childNode(withName: "htGRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRGDew(on root: SCNNode) {
        if root.childNode(withName: "htGRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRGStone(on root: SCNNode) {
        if root.childNode(withName: "htGRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRGBase(on root: SCNNode) {
        if root.childNode(withName: "htGRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
