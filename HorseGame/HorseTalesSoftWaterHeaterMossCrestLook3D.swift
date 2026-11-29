import SceneKit
import UIKit

/// Soft HT SoftWaterHeaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterHeaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVHBlooms(on: root)
        addAVHStems(on: root)
        addAVHLeaves(on: root)
        addAVHBees(on: root)
        addAVHDew(on: root)
        addAVHGrass(on: root)
        addAVHButterfly(on: root)
        addAVHStone(on: root)
        addAVHSoil(on: root)
        addAVHCloth(on: root)
        addAVHBase(on: root)
        addAVHShadow(on: root)
        polishSoftWaterHeaterMossCrestMaterials(on: root)
    }

    private static func addAVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterHeaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVHStems(on root: SCNNode) {
        if root.childNode(withName: "htAVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterHeaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterHeaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVHBees(on root: SCNNode) {
        if root.childNode(withName: "htAVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterHeaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVHDew(on root: SCNNode) {
        if root.childNode(withName: "htAVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterHeaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterHeaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterHeaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVHStone(on root: SCNNode) {
        if root.childNode(withName: "htAVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterHeaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterHeaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterHeaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVHBase(on root: SCNNode) {
        if root.childNode(withName: "htAVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterHeaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterHeaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterHeaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
