import SceneKit
import UIKit

/// Soft HT SoftSpringBeautyBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringBeautyBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVajBlooms(on: root)
        addVajStems(on: root)
        addVajLeaves(on: root)
        addVajBees(on: root)
        addVajDew(on: root)
        addVajGrass(on: root)
        addVajButterfly(on: root)
        addVajStone(on: root)
        addVajSoil(on: root)
        addVajCloth(on: root)
        addVajBase(on: root)
        addVajShadow(on: root)
        polishSoftSpringBeautyBedMossCrestMaterials(on: root)
    }

    private static func addVajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringBeautyBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVajStems(on root: SCNNode) {
        if root.childNode(withName: "htVajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringBeautyBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringBeautyBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVajBees(on root: SCNNode) {
        if root.childNode(withName: "htVajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringBeautyBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVajDew(on root: SCNNode) {
        if root.childNode(withName: "htVajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringBeautyBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVajGrass(on root: SCNNode) {
        if root.childNode(withName: "htVajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringBeautyBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringBeautyBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVajStone(on root: SCNNode) {
        if root.childNode(withName: "htVajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringBeautyBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVajSoil(on root: SCNNode) {
        if root.childNode(withName: "htVajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringBeautyBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVajCloth(on root: SCNNode) {
        if root.childNode(withName: "htVajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringBeautyBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVajBase(on root: SCNNode) {
        if root.childNode(withName: "htVajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringBeautyBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVajShadow(on root: SCNNode) {
        if root.childNode(withName: "htVajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVajShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringBeautyBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringBeautyBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
