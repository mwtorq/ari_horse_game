import SceneKit
import UIKit

/// Soft HT SoftWaterHeaterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterHeaterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWUBlooms(on: root)
        addGWUStems(on: root)
        addGWULeaves(on: root)
        addGWUBees(on: root)
        addGWUDew(on: root)
        addGWUGrass(on: root)
        addGWUButterfly(on: root)
        addGWUStone(on: root)
        addGWUSoil(on: root)
        addGWUCloth(on: root)
        addGWUBase(on: root)
        addGWUShadow(on: root)
        polishSoftWaterHeaterBarnMossCrestMaterials(on: root)
    }

    private static func addGWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterHeaterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWUStems(on root: SCNNode) {
        if root.childNode(withName: "htGWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterHeaterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterHeaterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWUBees(on root: SCNNode) {
        if root.childNode(withName: "htGWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterHeaterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWUDew(on root: SCNNode) {
        if root.childNode(withName: "htGWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterHeaterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterHeaterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterHeaterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWUStone(on root: SCNNode) {
        if root.childNode(withName: "htGWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterHeaterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHeaterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHeaterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWUBase(on root: SCNNode) {
        if root.childNode(withName: "htGWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHeaterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHeaterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterHeaterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
